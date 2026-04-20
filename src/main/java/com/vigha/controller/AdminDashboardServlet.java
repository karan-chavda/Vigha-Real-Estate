package com.vigha.controller;

import com.vigha.service.PropertyService;
import com.vigha.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {
    private final UserService us = new UserService();
    private final PropertyService ps = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try { req.setAttribute("totalUsers", us.countAll()); }
        catch (Exception e) { req.setAttribute("totalUsers", 0); }

        try { req.setAttribute("totalBrokers", us.countBrokers()); }
        catch (Exception e) { req.setAttribute("totalBrokers", 0); }

        try { req.setAttribute("totalListings", ps.countAll()); }
        catch (Exception e) { req.setAttribute("totalListings", 0); }

        try { req.setAttribute("pendingCount", ps.countByStatus("PENDING")); }
        catch (Exception e) { req.setAttribute("pendingCount", 0); }

        req.getRequestDispatcher("/WEB-INF/jsp/admin/dashboard.jsp").forward(req, resp);
    }
}
