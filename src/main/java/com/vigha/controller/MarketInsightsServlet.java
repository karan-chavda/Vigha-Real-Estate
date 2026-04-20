package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.dao.AnalyticsDAO;
import com.vigha.service.PropertyService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;

/**
 * Market Insights page — analytics and trends for all users.
 */
@WebServlet("/user/market-insights")
public class MarketInsightsServlet extends HttpServlet {
    private final AnalyticsDAO analyticsDAO = new AnalyticsDAO();
    private final PropertyService propertyService = new PropertyService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try { req.setAttribute("totalProperties", propertyService.countAll()); }
        catch (Exception e) { req.setAttribute("totalProperties", 0); }

        try { req.setAttribute("totalValue", analyticsDAO.getTotalListedValue()); }
        catch (Exception e) { req.setAttribute("totalValue", 0); }

        try { req.setAttribute("landTypeDistribution", analyticsDAO.getPropertyCountByLandType()); }
        catch (Exception e) { req.setAttribute("landTypeDistribution", Collections.emptyList()); }

        try { req.setAttribute("priceDistribution", analyticsDAO.getPriceDistribution()); }
        catch (Exception e) { req.setAttribute("priceDistribution", Collections.emptyList()); }

        try { req.setAttribute("geoDistribution", analyticsDAO.getGeographicDistribution()); }
        catch (Exception e) { req.setAttribute("geoDistribution", Collections.emptyList()); }

        req.getRequestDispatcher("/WEB-INF/jsp/user/market-insights.jsp").forward(req, resp);
    }
}
