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
        req.setAttribute("totalUsers", us.countAll());
        req.setAttribute("totalBrokers", us.countBrokers());
        req.setAttribute("totalListings", ps.countAll());
        req.setAttribute("pendingCount", ps.countByStatus("PENDING"));
        req.getRequestDispatcher("/WEB-INF/jsp/admin/dashboard.jsp").forward(req, resp);
    }
}
