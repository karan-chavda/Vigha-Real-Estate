package com.vigha.controller;

import com.vigha.model.Property;
import com.vigha.model.User;
import com.vigha.dao.SearchDAO;
import com.vigha.dao.LocationDAO;
import com.vigha.dao.FavoritesDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/search")
public class SearchServlet extends HttpServlet {
    private final SearchDAO searchDAO = new SearchDAO();
    private final LocationDAO locationDAO = new LocationDAO();
    private final FavoritesDAO favDAO = new FavoritesDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String keyword = req.getParameter("q");
        String sortBy = req.getParameter("sort");
        int page = parseInt(req.getParameter("page"), 1);
        int pageSize = 12;
        int offset = (page - 1) * pageSize;

        if (sortBy == null) sortBy = "newest";

        // Filter params
        int landTypeId = parseInt(req.getParameter("landType"), 0);
        int districtId = parseInt(req.getParameter("district"), 0);
        double minPrice = parseDouble(req.getParameter("minPrice"), 0);
        double maxPrice = parseDouble(req.getParameter("maxPrice"), 0);

        List<Property> results = searchDAO.search(keyword, sortBy, landTypeId, districtId, minPrice, maxPrice, pageSize, offset);
        int totalCount = searchDAO.countSearch(keyword, landTypeId, districtId, minPrice, maxPrice);
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);

        // Load filter options
        req.setAttribute("landTypes", locationDAO.getLandTypes());
        req.setAttribute("districts", locationDAO.getDistricts());

        // User favorites for heart icon toggle
        if (user != null) {
            req.setAttribute("favoriteIds", favDAO.getUserFavoriteIds(user.getUserId()));
        }

        req.setAttribute("results", results);
        req.setAttribute("keyword", keyword);
        req.setAttribute("sortBy", sortBy);
        req.setAttribute("selectedLandType", landTypeId);
        req.setAttribute("selectedDistrict", districtId);
        req.setAttribute("minPrice", minPrice > 0 ? minPrice : null);
        req.setAttribute("maxPrice", maxPrice > 0 ? maxPrice : null);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalCount", totalCount);

        req.getRequestDispatcher("/WEB-INF/jsp/user/search.jsp").forward(req, resp);
    }

    private int parseInt(String s, int defaultVal) {
        try { return Integer.parseInt(s); } catch (Exception e) { return defaultVal; }
    }
    private double parseDouble(String s, double defaultVal) {
        try { return Double.parseDouble(s); } catch (Exception e) { return defaultVal; }
    }
}
