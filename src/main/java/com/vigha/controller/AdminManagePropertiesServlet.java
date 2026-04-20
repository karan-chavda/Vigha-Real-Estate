package com.vigha.controller;

import com.vigha.model.Property;
import com.vigha.service.PropertyService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;

@WebServlet("/admin/properties")
public class AdminManagePropertiesServlet extends HttpServlet {
    private final PropertyService ps = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            int id = parseInt(req.getParameter("id"));
            try { ps.delete(id); } catch (Exception e) { e.printStackTrace(); }
            resp.sendRedirect(req.getContextPath() + "/admin/properties");
        } else if ("view".equals(action)) {
            int id = parseInt(req.getParameter("id"));
            try {
                Property p = ps.findById(id);
                if (p != null) {
                    req.setAttribute("property", p);
                    req.getRequestDispatcher("/WEB-INF/jsp/admin/property-detail.jsp").forward(req, resp);
                    return;
                }
            } catch (Exception e) { e.printStackTrace(); }
            req.getSession().setAttribute("flash", "Property not found.");
            resp.sendRedirect(req.getContextPath() + "/admin/properties");
        } else {
            try { req.setAttribute("properties", ps.findAll()); }
            catch (Exception e) { req.setAttribute("properties", Collections.emptyList()); }
            req.getRequestDispatcher("/WEB-INF/jsp/admin/manage-properties.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("updateStatus".equals(action)) {
            int id = parseInt(req.getParameter("propertyId"));
            String status = req.getParameter("status");
            if (id > 0 && status != null) {
                try { ps.updateStatus(id, status); } catch (Exception e) { e.printStackTrace(); }
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/properties");
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
