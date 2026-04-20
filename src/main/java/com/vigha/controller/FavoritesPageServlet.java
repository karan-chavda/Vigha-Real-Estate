package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.dao.*;
import com.vigha.service.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;
import java.util.Set;

/**
 * Handles favorites/wishlist page.
 */
@WebServlet("/user/favorites")
public class FavoritesPageServlet extends HttpServlet {
    private final FavoritesDAO favDAO = new FavoritesDAO();
    private final PropertyService propertyService = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        try {
            Set<Integer> favIds = favDAO.getFavoritePropertyIds(user.getUserId());
            if (!favIds.isEmpty()) {
                req.setAttribute("properties", propertyService.findByIds(favIds));
            }
            req.setAttribute("favoriteIds", favIds);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("properties", Collections.emptyList());
            req.setAttribute("favoriteIds", Collections.emptySet());
        }
        req.getRequestDispatcher("/WEB-INF/jsp/user/favorites.jsp").forward(req, resp);
    }
}
