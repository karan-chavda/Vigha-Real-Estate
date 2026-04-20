package com.vigha.controller;

import com.vigha.model.*;
import com.vigha.dao.*;
import com.vigha.service.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.Collections;

/**
 * Handles price negotiations between buyers and sellers.
 */
@WebServlet("/user/negotiations/*")
public class NegotiationServlet extends HttpServlet {
    private final NegotiationDAO negDAO = new NegotiationDAO();
    private final PropertyService propertyService = new PropertyService();
    private final NotificationService notifService = new NotificationService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/list".equals(path)) {
            try {
                req.setAttribute("negotiations", negDAO.findByUser(user.getUserId()));
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("negotiations", Collections.emptyList());
            }
            req.getRequestDispatcher("/WEB-INF/jsp/user/negotiations.jsp").forward(req, resp);
        } else if ("/view".equals(path)) {
            int negId = parseInt(req.getParameter("id"));
            try {
                PriceNegotiation neg = negDAO.findById(negId);
                if (neg != null && (neg.getBuyerId() == user.getUserId() || neg.getSellerId() == user.getUserId())) {
                    req.setAttribute("negotiation", neg);
                    req.setAttribute("currentUserId", user.getUserId());
                    req.getRequestDispatcher("/WEB-INF/jsp/user/negotiation-detail.jsp").forward(req, resp);
                    return;
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            resp.sendRedirect(req.getContextPath() + "/user/negotiations/list");
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/negotiations/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/start".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            try {
                Property property = propertyService.findById(propertyId);
                if (property != null && property.getUserId() != user.getUserId()) {
                    int negId = negDAO.createNegotiation(propertyId, user.getUserId(), property.getUserId());
                    if (negId > 0) {
                        BigDecimal amount = new BigDecimal(req.getParameter("amount"));
                        negDAO.addOffer(negId, user.getUserId(), amount, req.getParameter("message"));
                        try {
                            notifService.create(property.getUserId(), "Price Offer",
                                    user.getFullName() + " made an offer on " + property.getPropertyName(),
                                    "payments", "/user/negotiations/view?id=" + negId);
                        } catch (Exception ignored) {}
                        req.getSession().setAttribute("flash", "Offer sent!");
                        resp.sendRedirect(req.getContextPath() + "/user/negotiations/view?id=" + negId);
                        return;
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
                req.getSession().setAttribute("flash", "Error sending offer. Please try again.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/browse/view?id=" + propertyId);
        } else if ("/offer".equals(path)) {
            int negId = parseInt(req.getParameter("negotiationId"));
            try {
                BigDecimal amount = new BigDecimal(req.getParameter("amount"));
                String message = req.getParameter("message");
                negDAO.addOffer(negId, user.getUserId(), amount, message);
                PriceNegotiation neg = negDAO.findById(negId);
                if (neg != null) {
                    int otherId = (neg.getBuyerId() == user.getUserId()) ? neg.getSellerId() : neg.getBuyerId();
                    try {
                        notifService.create(otherId, "Counter Offer",
                                user.getFullName() + " sent a counter offer", "payments",
                                "/user/negotiations/view?id=" + negId);
                    } catch (Exception ignored) {}
                }
            } catch (Exception e) {
                e.printStackTrace();
                req.getSession().setAttribute("flash", "Error submitting offer.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/negotiations/view?id=" + negId);
        } else if ("/accept".equals(path)) {
            int offerId = parseInt(req.getParameter("offerId"));
            try {
                negDAO.acceptOffer(offerId);
                req.getSession().setAttribute("flash", "Offer accepted!");
            } catch (Exception e) {
                e.printStackTrace();
                req.getSession().setAttribute("flash", "Error accepting offer.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/negotiations/list");
        } else if ("/reject".equals(path)) {
            int offerId = parseInt(req.getParameter("offerId"));
            try {
                negDAO.rejectOffer(offerId);
            } catch (Exception e) {
                e.printStackTrace();
            }
            resp.sendRedirect(req.getContextPath() + "/user/negotiations/list");
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/negotiations/list");
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
