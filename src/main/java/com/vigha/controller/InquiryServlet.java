package com.vigha.controller;

import com.vigha.model.*;
import com.vigha.dao.*;
import com.vigha.service.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;

/**
 * Handles property inquiries — sending, viewing inbox, and status updates.
 */
@WebServlet("/user/inquiries/*")
public class InquiryServlet extends HttpServlet {
    private final InquiryDAO inquiryDAO = new InquiryDAO();
    private final PropertyService propertyService = new PropertyService();
    private final NotificationService notifService = new NotificationService();
    private final ActivityLogService activityLog = new ActivityLogService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/inbox".equals(path)) {
            try {
                req.setAttribute("inquiries", inquiryDAO.findByOwner(user.getUserId()));
                req.setAttribute("newCount", inquiryDAO.countByOwner(user.getUserId(), "NEW"));
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("inquiries", Collections.emptyList());
                req.setAttribute("newCount", 0);
            }
            req.getRequestDispatcher("/WEB-INF/jsp/user/inquiry-inbox.jsp").forward(req, resp);
        } else if ("/sent".equals(path)) {
            try {
                req.setAttribute("inquiries", inquiryDAO.findBySender(user.getUserId()));
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("inquiries", Collections.emptyList());
            }
            req.getRequestDispatcher("/WEB-INF/jsp/user/inquiry-sent.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/inquiries/inbox");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/send".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            try {
                Property property = propertyService.findById(propertyId);
                if (property != null && property.getUserId() != user.getUserId()) {
                    PropertyInquiry inq = new PropertyInquiry();
                    inq.setPropertyId(propertyId);
                    inq.setSenderId(user.getUserId());
                    inq.setOwnerId(property.getUserId());
                    inq.setMessage(req.getParameter("message"));
                    inq.setPhone(req.getParameter("phone"));
                    inq.setInquiryType(req.getParameter("inquiryType"));
                    int id = inquiryDAO.create(inq);
                    if (id > 0) {
                        try {
                            notifService.create(property.getUserId(), "New Inquiry",
                                    user.getFullName() + " sent an inquiry about " + property.getPropertyName(),
                                    "mail", "/user/inquiries/inbox");
                            activityLog.log(user.getUserId(), "SEND_INQUIRY", "property", propertyId,
                                    "Sent inquiry for: " + property.getPropertyName(), req);
                        } catch (Exception ignored) {}
                        req.getSession().setAttribute("flash", "Inquiry sent successfully!");
                    } else {
                        req.getSession().setAttribute("flash", "Could not send inquiry. Please try again.");
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                req.getSession().setAttribute("flash", "Error sending inquiry. Please try again.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/browse/view?id=" + propertyId);
        } else if ("/updateStatus".equals(path)) {
            int inquiryId = parseInt(req.getParameter("inquiryId"));
            String status = req.getParameter("status");
            try {
                inquiryDAO.updateStatus(inquiryId, status);
            } catch (Exception e) {
                e.printStackTrace();
            }
            resp.sendRedirect(req.getContextPath() + "/user/inquiries/inbox");
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/inquiries/inbox");
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
