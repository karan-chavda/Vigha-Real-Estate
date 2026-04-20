package com.vigha.controller;

import com.vigha.dao.LocationDAO;
import com.vigha.dao.UserDAO;
import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import com.vigha.service.PropertyService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/properties/form")
public class AdminPropertyFormServlet extends HttpServlet {
    private final PropertyService ps = new PropertyService();
    private final LocationDAO ld = new LocationDAO();
    private final UserDAO ud = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            int id = parseInt(idParam);
            Property p = ps.findById(id);
            if (p != null) {
                req.setAttribute("property", p);
                // The features returned by findById are just names. We might need feature IDs to preselect them.
                // PropertyDAO doesn't fetch feature IDs in findById natively, but for the form it's helpful.
                // We'll pass it anyway, but we might need a workaround or JS to select logic.
            }
        }

        req.setAttribute("users", ud.findAll());
        req.setAttribute("states", ld.getStates());
        req.setAttribute("landTypes", ld.getLandTypes());
        req.setAttribute("areaUnits", ld.getAreaUnits());
        req.setAttribute("features", ld.getFeatures());

        req.getRequestDispatcher("/WEB-INF/jsp/admin/property-form.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("propertyId");
        boolean isUpdate = idParam != null && !idParam.isEmpty() && parseInt(idParam) > 0;

        Property p = new Property();
        if (isUpdate) {
            p.setPropertyId(parseInt(idParam));
        }

        p.setUserId(parseInt(req.getParameter("userId")));
        p.setLandTypeId(parseInt(req.getParameter("landTypeId")));
        p.setPropertyName(req.getParameter("propertyName"));
        p.setSurveyNumber(req.getParameter("surveyNumber"));
        p.setDescription(req.getParameter("description"));
        p.setStateId(parseInt(req.getParameter("stateId")));
        p.setDistrictId(parseInt(req.getParameter("districtId")));
        p.setTalukaId(parseInt(req.getParameter("talukaId")));
        p.setVillageId(parseInt(req.getParameter("villageId")));
        p.setStatus(req.getParameter("status") != null ? req.getParameter("status") : "ACTIVE");

        // Currency
        String currencyParts = req.getParameter("currencyCode");
        if (currencyParts != null && currencyParts.contains("|")) {
            String[] cp = currencyParts.split("\\|");
            p.setCurrencyCode(cp[0]);
            p.setCurrencySymbol(cp[1]);
        } else {
            p.setCurrencyCode(currencyParts != null ? currencyParts : "INR");
            p.setCurrencySymbol("₹");
        }

        // Asking Price
        String askingPriceStr = req.getParameter("askingPrice");
        if (askingPriceStr != null && !askingPriceStr.isEmpty()) {
            p.setAskingPrice(parseDouble(askingPriceStr));
        }

        int propId = isUpdate ? p.getPropertyId() : 0;
        
        if (isUpdate) {
            ps.update(p);
        } else {
            propId = ps.create(p);
        }

        if (propId > 0) {
            List<PropertyArea> areas = new ArrayList<>();
            String[] unitIds = req.getParameterValues("unitId");
            String[] areaValues = req.getParameterValues("areaValue");
            String[] prices = req.getParameterValues("pricePerUnit");
            if (unitIds != null) {
                for (int i = 0; i < unitIds.length; i++) {
                    PropertyArea a = new PropertyArea();
                    a.setUnitId(parseInt(unitIds[i]));
                    a.setAreaValue(parseDouble(areaValues != null && i < areaValues.length ? areaValues[i] : "0"));
                    a.setPricePerUnit(parseDouble(prices != null && i < prices.length ? prices[i] : "0"));
                    a.setTotalPrice(a.getAreaValue() * a.getPricePerUnit());
                    areas.add(a);
                }
            }
            if (!areas.isEmpty()) {
                ps.saveAreas(propId, areas);
            }

            String[] featureIds = req.getParameterValues("featureId");
            if (featureIds != null) {
                List<Integer> fids = new ArrayList<>();
                for (String fid : featureIds) fids.add(parseInt(fid));
                ps.saveFeatures(propId, fids);
            } else {
                ps.saveFeatures(propId, new ArrayList<>()); // clear features if empty during update
            }
        }

        resp.sendRedirect(req.getContextPath() + "/admin/properties");
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
    private double parseDouble(String s) {
        try { return Double.parseDouble(s); } catch (Exception e) { return 0; }
    }
}
