package com.vigha.controller;

import com.vigha.dao.LocationDAO;
import com.vigha.model.DropdownItem;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/api/location/*")
public class LocationApiServlet extends HttpServlet {
    private final LocationDAO locationDAO = new LocationDAO();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        String path = req.getPathInfo();
        List<DropdownItem> result = null;

        if ("/countries".equals(path)) {
            result = locationDAO.getCountries();
        } else if ("/states".equals(path)) {
            int countryId = parseInt(req.getParameter("countryId"));
            result = locationDAO.getStatesByCountry(countryId);
        } else if ("/cities".equals(path)) {
            int spId = parseInt(req.getParameter("spId"));
            result = locationDAO.getCitiesByState(spId);
        } else if ("/localities".equals(path)) {
            int cityId = parseInt(req.getParameter("cityId"));
            result = locationDAO.getLocalitiesByCity(cityId);
        } else if ("/currency".equals(path)) {
            int countryId = parseInt(req.getParameter("countryId"));
            String currency = locationDAO.getCurrencyByCountry(countryId);
            resp.getWriter().write("{\"currency\":\"" + currency + "\"}");
            return;
        }
        // Backward-compatible routes
        else if ("/districts".equals(path)) {
            int stateId = parseInt(req.getParameter("stateId"));
            result = locationDAO.getStatesByCountry(stateId);
        } else if ("/talukas".equals(path)) {
            int districtId = parseInt(req.getParameter("districtId"));
            result = locationDAO.getCitiesByState(districtId);
        } else if ("/villages".equals(path)) {
            int talukaId = parseInt(req.getParameter("talukaId"));
            result = locationDAO.getLocalitiesByCity(talukaId);
        }

        if (result != null) {
            resp.getWriter().write(gson.toJson(result));
        } else {
            resp.getWriter().write("[]");
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
