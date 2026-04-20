package com.vigha.controller;

import com.vigha.model.*;
import com.vigha.dao.*;
import com.vigha.service.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/**
 * Handles property reports/flags for community moderation.
 */
@WebServlet("/user/report")
public class ReportServlet extends HttpServlet {
    private final ReportDAO reportDAO = new ReportDAO();
    private final NotificationService notifService = new NotificationService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        int propertyId = parseInt(req.getParameter("propertyId"));

        try {
            if (!reportDAO.hasReported(propertyId, user.getUserId())) {
                PropertyReport r = new PropertyReport();
                r.setPropertyId(propertyId);
                r.setReporterId(user.getUserId());
                r.setReason(req.getParameter("reason"));
                r.setDescription(req.getParameter("description"));
                reportDAO.create(r);
                req.getSession().setAttribute("flash", "Report submitted. Our team will review it.");
            } else {
                req.getSession().setAttribute("flash", "You've already reported this property.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("flash", "Error submitting report. Please try again.");
        }
        resp.sendRedirect(req.getContextPath() + "/user/browse/view?id=" + propertyId);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect(req.getContextPath() + "/user/dashboard");
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
