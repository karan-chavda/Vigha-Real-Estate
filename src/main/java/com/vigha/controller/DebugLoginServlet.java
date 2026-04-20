package com.vigha.controller;

import com.vigha.util.DBUtil;
import com.vigha.util.PasswordUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet("/debug-login")
public class DebugLoginServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.println("<html><body style='font-family:monospace;padding:20px;'>");

        String fix = req.getParameter("fix");
        if ("true".equals(fix)) {
            // Fix ALL user passwords to their plain-text hashed equivalents
            out.println("<h2>Fixing Passwords...</h2>");
            try (Connection conn = DBUtil.getConnection()) {
                // Set admin password to Admin@123
                String adminHash = PasswordUtil.hash("Admin@123");
                try (PreparedStatement ps = conn.prepareStatement("UPDATE users SET password = ? WHERE email = ?")) {
                    ps.setString(1, adminHash);
                    ps.setString(2, "admin@vigha.com");
                    int rows = ps.executeUpdate();
                    out.println("<p style='color:green'>✅ Admin password updated (" + rows + " row). Hash: " + adminHash + "</p>");
                }

                // Set user password to User@123
                String userHash = PasswordUtil.hash("User@123");
                try (PreparedStatement ps = conn.prepareStatement("UPDATE users SET password = ? WHERE email = ?")) {
                    ps.setString(1, userHash);
                    ps.setString(2, "krishpatel2446250@gmail.com");
                    int rows = ps.executeUpdate();
                    out.println("<p style='color:green'>✅ User password updated (" + rows + " row). Hash: " + userHash + "</p>");
                }

                // Set broker password to Broker@123
                String brokerHash = PasswordUtil.hash("Broker@123");
                try (PreparedStatement ps = conn.prepareStatement("UPDATE users SET password = ? WHERE email = ?")) {
                    ps.setString(1, brokerHash);
                    ps.setString(2, "rajesh.kumar@vigha.edu");
                    int rows = ps.executeUpdate();
                    out.println("<p style='color:green'>✅ Broker password updated (" + rows + " row). Hash: " + brokerHash + "</p>");
                }

                // Verify
                out.println("<h3>Verification:</h3>");
                try (PreparedStatement ps = conn.prepareStatement("SELECT email, password FROM users WHERE email = 'admin@vigha.com'")) {
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        String stored = rs.getString("password");
                        boolean match = PasswordUtil.verify("Admin@123", stored);
                        out.println("<p>admin@vigha.com / Admin@123 → " + (match ? "✅ MATCH" : "❌ NO MATCH") + "</p>");
                    }
                }
            } catch (Exception e) {
                out.println("<p style='color:red'>❌ Error: " + e.getMessage() + "</p>");
            }
            out.println("<br><a href='" + req.getContextPath() + "/auth' style='padding:10px 20px;background:#2563eb;color:white;border-radius:8px;text-decoration:none;font-weight:bold;'>→ Go to Login</a>");
        } else {
            out.println("<h2>Click below to fix all passwords</h2>");
            out.println("<p>This will set:<br>admin@vigha.com → <b>Admin@123</b><br>krishpatel2446250@gmail.com → <b>User@123</b><br>rajesh.kumar@vigha.edu → <b>Broker@123</b></p>");
            out.println("<a href='?fix=true' style='padding:10px 20px;background:#2563eb;color:white;border-radius:8px;text-decoration:none;font-weight:bold;'>Fix Passwords Now</a>");
        }

        out.println("</body></html>");
    }
}
