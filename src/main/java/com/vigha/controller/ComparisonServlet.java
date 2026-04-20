package com.vigha.controller;

import com.vigha.model.Property;
import com.vigha.model.User;
import com.vigha.service.PropertyService;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

/**
 * Property Comparison Tool — session-based compare basket (up to 3 properties).
 */
@WebServlet("/user/compare/*")
public class ComparisonServlet extends HttpServlet {
    private final PropertyService propertyService = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();

        if ("/add".equals(path)) {
            // AJAX: add property to comparison basket
            int propertyId = parseInt(req.getParameter("id"));
            @SuppressWarnings("unchecked")
            Set<Integer> basket = (Set<Integer>) req.getSession().getAttribute("compareBasket");
            if (basket == null) { basket = new LinkedHashSet<>(); }

            resp.setContentType("application/json");
            if (basket.size() >= 3 && !basket.contains(propertyId)) {
                resp.getWriter().print("{\"success\":false,\"error\":\"Maximum 3 properties can be compared\",\"count\":" + basket.size() + "}");
                return;
            }
            basket.add(propertyId);
            req.getSession().setAttribute("compareBasket", basket);
            resp.getWriter().print("{\"success\":true,\"count\":" + basket.size() + "}");
            return;

        } else if ("/remove".equals(path)) {
            int propertyId = parseInt(req.getParameter("id"));
            @SuppressWarnings("unchecked")
            Set<Integer> basket = (Set<Integer>) req.getSession().getAttribute("compareBasket");
            if (basket != null) basket.remove(propertyId);
            resp.setContentType("application/json");
            resp.getWriter().print("{\"success\":true,\"count\":" + (basket != null ? basket.size() : 0) + "}");
            return;

        } else if ("/clear".equals(path)) {
            req.getSession().removeAttribute("compareBasket");
            resp.setContentType("application/json");
            resp.getWriter().print("{\"success\":true,\"count\":0}");
            return;

        } else if ("/count".equals(path)) {
            @SuppressWarnings("unchecked")
            Set<Integer> basket = (Set<Integer>) req.getSession().getAttribute("compareBasket");
            resp.setContentType("application/json");
            resp.getWriter().print("{\"count\":" + (basket != null ? basket.size() : 0) + "}");
            return;
        }

        // Default: show comparison page
        @SuppressWarnings("unchecked")
        Set<Integer> basket = (Set<Integer>) req.getSession().getAttribute("compareBasket");
        List<Property> properties = new ArrayList<>();
        if (basket != null && !basket.isEmpty()) {
            properties = propertyService.findByIds(basket);
        }
        req.setAttribute("compareProperties", properties);
        req.getRequestDispatcher("/WEB-INF/jsp/user/comparison.jsp").forward(req, resp);
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
