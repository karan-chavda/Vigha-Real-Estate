package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.service.*;
import com.vigha.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.*;

/**
 * Export data as CSV — properties, favorites, etc.
 */
@WebServlet("/user/export/*")
public class ExportServlet extends HttpServlet {
    private final PropertyService propertyService = new PropertyService();
    private final FavoritesDAO favDAO = new FavoritesDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String path = req.getPathInfo();
        if (path == null) path = "/";

        resp.setContentType("text/csv;charset=UTF-8");

        if ("/my-properties".equals(path)) {
            resp.setHeader("Content-Disposition", "attachment; filename=\"my-properties.csv\"");
            PrintWriter out = resp.getWriter();
            out.println("Property Name,Land Type,District,Village,Status,View Count,Created At");
            var props = propertyService.findByUser(user.getUserId());
            for (var p : props) {
                out.println(csvEscape(p.getPropertyName()) + "," +
                        csvEscape(p.getLandTypeName()) + "," +
                        csvEscape(p.getDistrictName()) + "," +
                        csvEscape(p.getVillageName()) + "," +
                        p.getStatus() + "," +
                        p.getViewCount() + "," +
                        p.getCreatedAt());
            }
        } else if ("/favorites".equals(path)) {
            resp.setHeader("Content-Disposition", "attachment; filename=\"favorites.csv\"");
            PrintWriter out = resp.getWriter();
            out.println("Property Name,Land Type,District,Village,Owner");
            Set<Integer> favIds = favDAO.getFavoritePropertyIds(user.getUserId());
            if (!favIds.isEmpty()) {
                var props = propertyService.findByIds(favIds);
                for (var p : props) {
                    out.println(csvEscape(p.getPropertyName()) + "," +
                            csvEscape(p.getLandTypeName()) + "," +
                            csvEscape(p.getDistrictName()) + "," +
                            csvEscape(p.getVillageName()) + "," +
                            csvEscape(p.getOwnerName()));
                }
            }
        }
    }

    private String csvEscape(String s) {
        if (s == null) return "";
        if (s.contains(",") || s.contains("\"") || s.contains("\n")) {
            return "\"" + s.replace("\"", "\"\"") + "\"";
        }
        return s;
    }
}
