package com.vigha.controller;

import com.vigha.dao.LocationDAO;
import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import com.vigha.model.User;
import com.vigha.service.PropertyService;
import com.vigha.service.ActivityLogService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;

@WebServlet("/user/sell/*")
@MultipartConfig(maxFileSize = 10485760, maxRequestSize = 52428800) // 10MB per file, 50MB total
public class SellPropertyServlet extends HttpServlet {
    private final PropertyService propertyService = new PropertyService();
    private final LocationDAO locationDAO = new LocationDAO();
    private final ActivityLogService activityLog = new ActivityLogService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/step1";

        switch (path) {
            case "/step1":
                req.setAttribute("landTypes", locationDAO.getLandTypes());
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step1.jsp").forward(req, resp);
                break;
            case "/step2":
                req.setAttribute("states", locationDAO.getStates());
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step2.jsp").forward(req, resp);
                break;
            case "/step3":
                req.setAttribute("areaUnits", locationDAO.getAreaUnits());
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step3.jsp").forward(req, resp);
                break;
            case "/step4":
                req.setAttribute("features", locationDAO.getFeatures());
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step4.jsp").forward(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/user/sell/step1");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null || path.equals("/")) path = "/step1";
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }

        switch (path) {
            case "/step1": {
                Property p = new Property();
                p.setUserId(user.getUserId());
                p.setLandTypeId(parseInt(req.getParameter("landTypeId")));
                p.setPropertyName(req.getParameter("propertyName"));
                p.setSurveyNumber(req.getParameter("surveyNumber"));
                p.setDescription(req.getParameter("description"));
                session.setAttribute("sellProperty", p);
                resp.sendRedirect(req.getContextPath() + "/user/sell/step2");
                break;
            }
            case "/step2": {
                Property p = (Property) session.getAttribute("sellProperty");
                if (p == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }
                p.setStateId(parseInt(req.getParameter("stateId")));
                p.setDistrictId(parseInt(req.getParameter("districtId")));
                p.setTalukaId(parseInt(req.getParameter("talukaId")));
                p.setVillageId(parseInt(req.getParameter("villageId")));
                session.setAttribute("sellProperty", p);
                resp.sendRedirect(req.getContextPath() + "/user/sell/step3");
                break;
            }
            case "/step3": {
                Property p = (Property) session.getAttribute("sellProperty");
                if (p == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }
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
                session.setAttribute("sellAreas", areas);
                resp.sendRedirect(req.getContextPath() + "/user/sell/step4");
                break;
            }
            case "/step4": {
                Property p = (Property) session.getAttribute("sellProperty");
                if (p == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }

                // Create property
                int propId = propertyService.create(p);
                if (propId > 0) {
                    // Save areas
                    @SuppressWarnings("unchecked")
                    List<PropertyArea> areas = (List<PropertyArea>) session.getAttribute("sellAreas");
                    if (areas != null && !areas.isEmpty()) {
                        propertyService.saveAreas(propId, areas);
                    }
                    // Save features
                    String[] featureIds = req.getParameterValues("featureId");
                    if (featureIds != null) {
                        List<Integer> fids = new ArrayList<>();
                        for (String fid : featureIds) fids.add(parseInt(fid));
                        propertyService.saveFeatures(propId, fids);
                    }

                    // ===== SAVE IMAGES =====
                    Collection<Part> parts = req.getParts();
                    List<String> imagePaths = new ArrayList<>();
                    String uploadDir = getServletContext().getRealPath("/uploads/properties/");
                    Files.createDirectories(Paths.get(uploadDir));

                    for (Part part : parts) {
                        if ("propertyImages".equals(part.getName()) && part.getSize() > 0) {
                            String origName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                            String contentType = part.getContentType();
                            // Validate file is an image
                            if (contentType != null && contentType.startsWith("image/")) {
                                String fileName = propId + "_" + System.currentTimeMillis() + "_" + origName.replaceAll("[^a-zA-Z0-9._-]", "_");
                                part.write(uploadDir + fileName);
                                imagePaths.add("properties/" + fileName);
                            }
                        }
                    }
                    if (!imagePaths.isEmpty()) {
                        propertyService.saveImages(propId, imagePaths);
                    }

                    // Log activity
                    activityLog.log(user.getUserId(), "CREATE_PROPERTY", "property", propId, "Created property: " + p.getPropertyName(), req);
                    // Clean session
                    session.removeAttribute("sellProperty");
                    session.removeAttribute("sellAreas");
                }
                resp.sendRedirect(req.getContextPath() + "/user/dashboard");
                break;
            }
            default:
                resp.sendRedirect(req.getContextPath() + "/user/sell/step1");
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
    private double parseDouble(String s) {
        try { return Double.parseDouble(s); } catch (Exception e) { return 0; }
    }
}
