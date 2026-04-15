package com.vigha.controller;

import com.vigha.dao.FavoritesDAO;
import com.vigha.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/user/favorite")
public class FavoriteServlet extends HttpServlet {
    private final FavoritesDAO favDAO = new FavoritesDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        PrintWriter out = resp.getWriter();
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { out.print("{\"error\":\"Not authenticated\"}"); return; }

        String action = req.getParameter("action");
        int propertyId = 0;
        try { propertyId = Integer.parseInt(req.getParameter("propertyId")); } catch (Exception e) { /* ignore */ }

        if (propertyId <= 0) { out.print("{\"error\":\"Invalid property\"}"); return; }

        boolean result;
        if ("remove".equals(action)) {
            result = favDAO.removeFavorite(user.getUserId(), propertyId);
            out.print("{\"success\":" + result + ",\"favorited\":false}");
        } else {
            result = favDAO.addFavorite(user.getUserId(), propertyId);
            out.print("{\"success\":" + result + ",\"favorited\":true}");
        }
    }
}
