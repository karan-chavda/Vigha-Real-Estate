package com.vigha.controller;

import com.vigha.model.*;
import com.vigha.dao.*;
import com.vigha.service.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

/**
 * Handles property visit scheduling — request, confirm, cancel.
 */
@WebServlet("/user/visits/*")
public class VisitServlet extends HttpServlet {
    private final VisitDAO visitDAO = new VisitDAO();
    private final PropertyService propertyService = new PropertyService();
    private final NotificationService notifService = new NotificationService();
    private final ActivityLogService activityLog = new ActivityLogService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/my-visits".equals(path)) {
            try {
                req.setAttribute("asVisitor", visitDAO.findByVisitor(user.getUserId()));
                req.setAttribute("asOwner", visitDAO.findByOwner(user.getUserId()));
                req.setAttribute("pendingCount", visitDAO.countByOwner(user.getUserId(), "REQUESTED"));
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("asVisitor", java.util.Collections.emptyList());
                req.setAttribute("asOwner", java.util.Collections.emptyList());
                req.setAttribute("pendingCount", 0);
            }
            req.getRequestDispatcher("/WEB-INF/jsp/user/visits.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/visits/my-visits");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/schedule".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            try {
                Property property = propertyService.findById(propertyId);
                if (property != null && property.getUserId() != user.getUserId()) {
                    PropertyVisit v = new PropertyVisit();
                    v.setPropertyId(propertyId);
                    v.setVisitorId(user.getUserId());
                    v.setOwnerId(property.getUserId());
                    String dateStr = req.getParameter("visitDate");
                    if (dateStr != null && !dateStr.isEmpty()) {
                        v.setVisitDate(Date.valueOf(dateStr));
                    } else {
                        v.setVisitDate(new Date(System.currentTimeMillis()));
                    }
                    v.setVisitTime(req.getParameter("visitTime"));
                    v.setMessage(req.getParameter("message"));
                    int id = visitDAO.create(v);
                    if (id > 0) {
                        try {
                            notifService.create(property.getUserId(), "Visit Request",
                                    user.getFullName() + " wants to visit " + property.getPropertyName(),
                                    "event", "/user/visits/my-visits");
                            activityLog.log(user.getUserId(), "SCHEDULE_VISIT", "property", propertyId,
                                    "Scheduled visit for: " + property.getPropertyName(), req);
                        } catch (Exception ignored) {}
                        req.getSession().setAttribute("flash", "Visit request sent!");
                    } else {
                        req.getSession().setAttribute("flash", "Could not schedule visit. Please try again.");
                    }
                } else {
                    req.getSession().setAttribute("flash", "Cannot schedule visit for this property.");
                }
            } catch (Exception e) {
                e.printStackTrace();
                req.getSession().setAttribute("flash", "Error scheduling visit. Please try again.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/browse/view?id=" + propertyId);
        } else if ("/update".equals(path)) {
            int visitId = parseInt(req.getParameter("visitId"));
            String status = req.getParameter("status");
            String notes = req.getParameter("ownerNotes");
            try {
                visitDAO.updateStatus(visitId, status, notes);
                req.getSession().setAttribute("flash", "Visit " + status.toLowerCase());
            } catch (Exception e) {
                e.printStackTrace();
                req.getSession().setAttribute("flash", "Error updating visit status.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/visits/my-visits");
        } else {
            // Default: redirect to visits page instead of doing nothing (which causes blank 404)
            resp.sendRedirect(req.getContextPath() + "/user/visits/my-visits");
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
