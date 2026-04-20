package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.model.Property;
import com.vigha.dao.LocationDAO;
import com.vigha.dao.PropertyDAO;
import com.vigha.service.PropertyService;
import com.vigha.service.ActivityLogService;
import com.vigha.service.NotificationService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

/**
 * Enhanced My Properties with Edit/Delete/Status management.
 */
@WebServlet("/user/my-properties/*")
public class MyPropertiesServlet extends HttpServlet {
    private final PropertyService propertyService = new PropertyService();
    private final PropertyDAO propertyDAO = new PropertyDAO();
    private final LocationDAO locationDAO = new LocationDAO();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final NotificationService notifService = new NotificationService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        if ("/".equals(path)) {
            try {
                List<Property> properties = propertyService.findByUser(user.getUserId());
                req.setAttribute("properties", properties);

                // Stats
                long activeCount = properties.stream().filter(p -> "ACTIVE".equals(p.getStatus())).count();
                long soldCount = properties.stream().filter(p -> "SOLD".equals(p.getStatus())).count();
                long inactiveCount = properties.stream().filter(p -> "INACTIVE".equals(p.getStatus())).count();
                long totalViews = properties.stream().mapToLong(Property::getViewCount).sum();
                req.setAttribute("activeCount", activeCount);
                req.setAttribute("soldCount", soldCount);
                req.setAttribute("inactiveCount", inactiveCount);
                req.setAttribute("totalViews", totalViews);
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("properties", java.util.Collections.emptyList());
                req.setAttribute("activeCount", 0L);
                req.setAttribute("soldCount", 0L);
                req.setAttribute("inactiveCount", 0L);
                req.setAttribute("totalViews", 0L);
            }
            req.getRequestDispatcher("/WEB-INF/jsp/user/my-properties.jsp").forward(req, resp);
        } else if ("/analytics".equals(path)) {
            int propertyId = parseInt(req.getParameter("id"));
            try {
                Property p = propertyService.findById(propertyId);
                if (p != null && p.getUserId() == user.getUserId()) {
                    req.setAttribute("property", p);
                    req.getRequestDispatcher("/WEB-INF/jsp/user/property-analytics.jsp").forward(req, resp);
                    return;
                }
            } catch (Exception e) { e.printStackTrace(); }
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");
        } else if ("/edit".equals(path)) {
            int propertyId = parseInt(req.getParameter("id"));
            try {
                Property p = propertyService.findById(propertyId);
                if (p != null && p.getUserId() == user.getUserId()) {
                    req.setAttribute("property", p);
                    req.setAttribute("featureIds", propertyDAO.getFeatureIds(propertyId));
                    req.setAttribute("countries", locationDAO.getCountries());
                    req.setAttribute("landTypes", locationDAO.getLandTypes());
                    req.setAttribute("features", locationDAO.getFeatures());
                    req.setAttribute("areaUnits", locationDAO.getAreaUnits());
                    req.setAttribute("roadTypes", locationDAO.getRoadTypes());
                    req.getRequestDispatcher("/WEB-INF/jsp/user/sell-edit.jsp").forward(req, resp);
                    return;
                }
            } catch (Exception e) { e.printStackTrace(); }
            req.getSession().setAttribute("flash", "Property not found or you do not have permission.");
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        // Handle JSON responses for AJAX calls
        String contentType = req.getContentType();
        boolean isAjax = req.getHeader("X-Requested-With") != null ||
                (contentType != null && contentType.contains("application/json"));

        if ("/delete".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            Property p = propertyService.findById(propertyId);

            // Ownership check
            if (p != null && p.getUserId() == user.getUserId()) {
                propertyService.delete(propertyId);
                activityLog.log(user.getUserId(), "DELETE_PROPERTY", "property", propertyId,
                        "Deleted property: " + p.getPropertyName(), req);

                if (isAjax) {
                    resp.setContentType("application/json");
                    resp.getWriter().print("{\"success\":true}");
                    return;
                }
                req.getSession().setAttribute("flash", "Property deleted successfully.");
            } else {
                if (isAjax) {
                    resp.setContentType("application/json");
                    resp.getWriter().print("{\"success\":false,\"error\":\"Unauthorized\"}");
                    return;
                }
                req.getSession().setAttribute("flash", "You can only delete your own properties.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");

        } else if ("/status".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            String newStatus = req.getParameter("status");
            Property p = propertyService.findById(propertyId);

            // Ownership check + validate status transition
            if (p != null && p.getUserId() == user.getUserId() && isValidTransition(p.getStatus(), newStatus)) {
                propertyService.updateStatus(propertyId, newStatus);
                activityLog.log(user.getUserId(), "STATUS_CHANGE", "property", propertyId,
                        "Changed status to " + newStatus + " for: " + p.getPropertyName(), req);

                if (isAjax) {
                    resp.setContentType("application/json");
                    resp.getWriter().print("{\"success\":true,\"newStatus\":\"" + newStatus + "\"}");
                    return;
                }
                req.getSession().setAttribute("flash", "Property marked as " + newStatus);
            } else {
                if (isAjax) {
                    resp.setContentType("application/json");
                    resp.getWriter().print("{\"success\":false,\"error\":\"Invalid status transition\"}");
                    return;
                }
            }
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");

        } else if ("/bulk-status".equals(path)) {
            String[] propertyIds = req.getParameterValues("propertyIds");
            String newStatus = req.getParameter("status");
            int count = 0;
            if (propertyIds != null) {
                for (String idStr : propertyIds) {
                    int pid = parseInt(idStr);
                    Property p = propertyService.findById(pid);
                    if (p != null && p.getUserId() == user.getUserId()) {
                        propertyService.updateStatus(pid, newStatus);
                        count++;
                    }
                }
            }
            req.getSession().setAttribute("flash", count + " properties updated to " + newStatus);
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");

        } else if ("/bulk-delete".equals(path)) {
            String[] propertyIds = req.getParameterValues("propertyIds");
            int count = 0;
            if (propertyIds != null) {
                for (String idStr : propertyIds) {
                    int pid = parseInt(idStr);
                    Property p = propertyService.findById(pid);
                    if (p != null && p.getUserId() == user.getUserId()) {
                        propertyService.delete(pid);
                        count++;
                    }
                }
            }
            req.getSession().setAttribute("flash", count + " properties deleted.");
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");

        } else if ("/edit".equals(path)) {
            int propertyId = parseInt(req.getParameter("propertyId"));
            Property p = propertyService.findById(propertyId);
            if (p != null && p.getUserId() == user.getUserId()) {
                p.setPropertyName(req.getParameter("propertyName"));
                p.setDescription(req.getParameter("description"));
                p.setSurveyNumber(req.getParameter("surveyNumber"));
                p.setLandTypeId(parseInt(req.getParameter("landTypeId")));
                p.setCountryId(parseInt(req.getParameter("countryId")));
                p.setSpId(parseInt(req.getParameter("spId")));
                p.setCityId(parseInt(req.getParameter("cityId")));
                p.setLocalityId(parseInt(req.getParameter("localityId")));
                p.setAddressLine(req.getParameter("addressLine"));
                String currParts = req.getParameter("currencyCode");
                if (currParts != null && currParts.contains("|")) {
                    String[] cp = currParts.split("\\|");
                    p.setCurrencyCode(cp[0]);
                    p.setCurrencySymbol(cp[1]);
                }
                try { p.setAskingPrice(Double.parseDouble(req.getParameter("askingPrice"))); } catch (Exception ignored) {}
                p.setNegotiable("on".equals(req.getParameter("negotiable")) || "true".equals(req.getParameter("negotiable")));

                propertyService.update(p);

                // Features
                String[] fids = req.getParameterValues("featureId");
                java.util.List<Integer> featureIds = new java.util.ArrayList<>();
                if (fids != null) { for (String fid : fids) featureIds.add(parseInt(fid)); }
                propertyService.saveFeatures(propertyId, featureIds);

                activityLog.log(user.getUserId(), "UPDATE_PROPERTY", "property", propertyId,
                        "Updated property: " + p.getPropertyName(), req);
                req.getSession().setAttribute("flash", "Property updated successfully!");
            } else {
                req.getSession().setAttribute("flash", "You do not have permission to edit this property.");
            }
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");
        } else {
            resp.sendRedirect(req.getContextPath() + "/user/my-properties/");
        }
    }

    private boolean isValidTransition(String current, String target) {
        if (current == null || target == null) return false;
        switch (current) {
            case "ACTIVE": return "INACTIVE".equals(target) || "SOLD".equals(target);
            case "INACTIVE": return "ACTIVE".equals(target) || "SOLD".equals(target);
            case "PENDING_REVIEW": return false; // Only admin can transition
            case "SOLD": return false; // Terminal state
            default: return false;
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
