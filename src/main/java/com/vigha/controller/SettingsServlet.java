package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.dao.UserDAO;
import com.vigha.service.ActivityLogService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/user/settings")
public class SettingsServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();
    private final ActivityLogService activityLog = new ActivityLogService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/user/settings.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String action = req.getParameter("action");

        // JSON response helper
        boolean isAjax = "XMLHttpRequest".equals(req.getHeader("X-Requested-With"));

        if ("change-password".equals(action)) {
            String currentPw = req.getParameter("currentPassword");
            String newPw = req.getParameter("newPassword");
            String confirmPw = req.getParameter("confirmPassword");

            if (currentPw == null || newPw == null || confirmPw == null) {
                req.getSession().setAttribute("flash", "All fields are required.");
                resp.sendRedirect(req.getContextPath() + "/user/settings");
                return;
            }
            if (!newPw.equals(confirmPw)) {
                req.getSession().setAttribute("flash", "Passwords do not match.");
                resp.sendRedirect(req.getContextPath() + "/user/settings");
                return;
            }
            if (newPw.length() < 8) {
                req.getSession().setAttribute("flash", "New password must be at least 8 characters.");
                resp.sendRedirect(req.getContextPath() + "/user/settings");
                return;
            }
            // Verify current password
            if (!userDAO.verifyPassword(user.getUserId(), currentPw)) {
                req.getSession().setAttribute("flash", "Current password is incorrect.");
                resp.sendRedirect(req.getContextPath() + "/user/settings");
                return;
            }
            // Update password
            boolean ok = userDAO.updatePassword(user.getUserId(), newPw);
            if (ok) {
                activityLog.log(user.getUserId(), "CHANGE_PASSWORD", "user", user.getUserId(), "Changed password", req);
                req.getSession().setAttribute("flash", "Password changed successfully!");
            } else {
                req.getSession().setAttribute("flash", "Failed to update password. Try again.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/settings");

        } else if ("toggle-theme".equals(action)) {
            String theme = req.getParameter("theme");
            if (theme == null) theme = "light";
            userDAO.updateTheme(user.getUserId(), theme);
            user.setPreferredTheme(theme);
            req.getSession().setAttribute("loggedInUser", user);
            if (isAjax) {
                resp.setContentType("application/json");
                resp.getWriter().print("{\"success\":true,\"theme\":\"" + theme + "\"}");
            } else {
                resp.sendRedirect(req.getContextPath() + "/user/settings");
            }

        } else if ("delete-account".equals(action)) {
            String password = req.getParameter("deletePassword");
            if (password == null || !userDAO.verifyPassword(user.getUserId(), password)) {
                req.getSession().setAttribute("flash", "Incorrect password. Account not deleted.");
                resp.sendRedirect(req.getContextPath() + "/user/settings");
                return;
            }
            activityLog.log(user.getUserId(), "DELETE_ACCOUNT", "user", user.getUserId(), "User deleted their account", req);
            boolean deleted = userDAO.delete(user.getUserId());
            if (deleted) {
                req.getSession().invalidate();
                resp.sendRedirect(req.getContextPath() + "/auth?deleted=true");
            } else {
                req.getSession().setAttribute("flash", "Failed to delete account. Try again.");
                resp.sendRedirect(req.getContextPath() + "/user/settings");
            }

        } else {
            resp.sendRedirect(req.getContextPath() + "/user/settings");
        }
    }
}
