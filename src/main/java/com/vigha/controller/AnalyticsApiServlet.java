package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.*;

/**
 * API endpoints for analytics data (JSON responses for Chart.js).
 */
@WebServlet("/api/analytics/*")
public class AnalyticsApiServlet extends HttpServlet {
    private final AnalyticsDAO analyticsDAO = new AnalyticsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        String path = req.getPathInfo();
        if (path == null) { out.print("{}"); return; }

        switch (path) {
            case "/avg-price-by-district":
                int landTypeId = parseInt(req.getParameter("landTypeId"));
                out.print(toJson(analyticsDAO.getAvgPriceByDistrict(landTypeId)));
                break;
            case "/land-type-distribution":
                out.print(toJson(analyticsDAO.getPropertyCountByLandType()));
                break;
            case "/listing-trend":
                int days = parseInt(req.getParameter("days"));
                out.print(toJson(analyticsDAO.getListingTrend(days > 0 ? days : 30)));
                break;
            case "/price-distribution":
                out.print(toJson(analyticsDAO.getPriceDistribution()));
                break;
            case "/property-views":
                int propId = parseInt(req.getParameter("propertyId"));
                int viewDays = parseInt(req.getParameter("days"));
                out.print(toJson(analyticsDAO.getPropertyViewTrend(propId, viewDays > 0 ? viewDays : 30)));
                break;
            case "/user-growth":
                int growthDays = parseInt(req.getParameter("days"));
                out.print(toJson(analyticsDAO.getUserGrowth(growthDays > 0 ? growthDays : 30)));
                break;
            case "/most-viewed":
                int limit = parseInt(req.getParameter("limit"));
                out.print(toJson(analyticsDAO.getMostViewedProperties(limit > 0 ? limit : 10)));
                break;
            case "/geographic":
                out.print(toJson(analyticsDAO.getGeographicDistribution()));
                break;
            case "/auto-suggest":
                String q = req.getParameter("q");
                if (q != null && q.length() >= 2) {
                    out.print(toJson(analyticsDAO.autoSuggest(q, 8)));
                } else {
                    out.print("[]");
                }
                break;
            default:
                out.print("{}");
        }
    }

    private String toJson(List<Map<String, Object>> list) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) sb.append(",");
            sb.append("{");
            Map<String, Object> m = list.get(i);
            int j = 0;
            for (Map.Entry<String, Object> e : m.entrySet()) {
                if (j > 0) sb.append(",");
                sb.append("\"").append(e.getKey()).append("\":");
                if (e.getValue() instanceof String) {
                    sb.append("\"").append(((String) e.getValue()).replace("\"", "\\\"")).append("\"");
                } else {
                    sb.append(e.getValue());
                }
                j++;
            }
            sb.append("}");
        }
        sb.append("]");
        return sb.toString();
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
