package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;

/**
 * Handles saved search alerts — save, list, delete, toggle.
 */
@WebServlet("/user/saved-searches/*")
public class SavedSearchServlet extends HttpServlet {
    private final SavedSearchDAO ssDAO = new SavedSearchDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        try {
            req.setAttribute("savedSearches", ssDAO.findByUser(user.getUserId()));
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("savedSearches", Collections.emptyList());
        }
        req.getRequestDispatcher("/WEB-INF/jsp/user/saved-searches.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();
        if (path == null) path = "/";

        try {
            if ("/save".equals(path)) {
                com.vigha.model.SavedSearch s = new com.vigha.model.SavedSearch();
                s.setUserId(user.getUserId());
                s.setSearchName(req.getParameter("searchName"));
                s.setKeyword(req.getParameter("keyword"));
                s.setLandTypeId(parseInt(req.getParameter("landTypeId")));
                s.setDistrictId(parseInt(req.getParameter("districtId")));
                String minP = req.getParameter("minPrice");
                String maxP = req.getParameter("maxPrice");
                if (minP != null && !minP.isEmpty()) s.setMinPrice(new java.math.BigDecimal(minP));
                if (maxP != null && !maxP.isEmpty()) s.setMaxPrice(new java.math.BigDecimal(maxP));
                ssDAO.create(s);
                req.getSession().setAttribute("flash", "Search saved! You'll be notified of matching properties.");
            } else if ("/delete".equals(path)) {
                ssDAO.delete(parseInt(req.getParameter("searchId")), user.getUserId());
            } else if ("/toggle".equals(path)) {
                ssDAO.toggleActive(parseInt(req.getParameter("searchId")), user.getUserId());
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("flash", "Error processing request.");
        }
        resp.sendRedirect(req.getContextPath() + "/user/saved-searches/");
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
