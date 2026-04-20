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
@MultipartConfig(maxFileSize = 10485760, maxRequestSize = 52428800)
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
                req.setAttribute("countries", locationDAO.getCountries());
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step2.jsp").forward(req, resp);
                break;
            case "/step3":
                req.setAttribute("areaUnits", locationDAO.getAreaUnits());
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step3.jsp").forward(req, resp);
                break;
            case "/step4":
                req.setAttribute("features", locationDAO.getFeatures());
                req.setAttribute("roadTypes", locationDAO.getRoadTypes());
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step4.jsp").forward(req, resp);
                break;
            case "/step5":
                // Preview & submit — load session data for review
                HttpSession session = req.getSession();
                Property preview = (Property) session.getAttribute("sellProperty");
                if (preview == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }
                req.setAttribute("preview", preview);
                @SuppressWarnings("unchecked")
                List<PropertyArea> previewAreas = (List<PropertyArea>) session.getAttribute("sellAreas");
                req.setAttribute("previewAreas", previewAreas);
                @SuppressWarnings("unchecked")
                List<String> previewFeatures = (List<String>) session.getAttribute("sellFeatureNames");
                req.setAttribute("previewFeatures", previewFeatures);
                req.getRequestDispatcher("/WEB-INF/jsp/user/sell-step5.jsp").forward(req, resp);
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
                // Store land type name for preview
                String ltName = req.getParameter("landTypeName");
                if (ltName != null) p.setLandTypeName(ltName);
                session.setAttribute("sellProperty", p);
                resp.sendRedirect(req.getContextPath() + "/user/sell/step2");
                break;
            }
            case "/step2": {
                Property p = (Property) session.getAttribute("sellProperty");
                if (p == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }
                p.setCountryId(parseInt(req.getParameter("countryId")));
                p.setSpId(parseInt(req.getParameter("spId")));
                p.setCityId(parseInt(req.getParameter("cityId")));
                p.setLocalityId(parseInt(req.getParameter("localityId")));
                p.setAddressLine(req.getParameter("addressLine"));
                // Store display names for preview
                p.setCountryName(req.getParameter("countryName"));
                p.setSpName(req.getParameter("spName"));
                p.setCityName(req.getParameter("cityName"));
                p.setLocalityName(req.getParameter("localityName"));
                session.setAttribute("sellProperty", p);
                resp.sendRedirect(req.getContextPath() + "/user/sell/step3");
                break;
            }
            case "/step3": {
                Property p = (Property) session.getAttribute("sellProperty");
                if (p == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }
                // Currency
                String currencyParts = req.getParameter("currencyCode"); // "INR|₹"
                if (currencyParts != null && currencyParts.contains("|")) {
                    String[] cp = currencyParts.split("\\|");
                    p.setCurrencyCode(cp[0]);
                    p.setCurrencySymbol(cp[1]);
                } else {
                    p.setCurrencyCode(currencyParts != null ? currencyParts : "INR");
                    p.setCurrencySymbol("₹");
                }
                p.setAskingPrice(parseDouble(req.getParameter("askingPrice")));
                p.setNegotiable("on".equals(req.getParameter("negotiable")) || "true".equals(req.getParameter("negotiable")));

                // Optional area breakdown
                List<PropertyArea> areas = new ArrayList<>();
                String areaVal = req.getParameter("areaValue");
                String unitId = req.getParameter("unitId");
                if (areaVal != null && !areaVal.isBlank() && parseDouble(areaVal) > 0) {
                    PropertyArea a = new PropertyArea();
                    a.setUnitId(parseInt(unitId != null ? unitId : "1"));
                    a.setAreaValue(parseDouble(areaVal));
                    a.setPricePerUnit(p.getAskingPrice() > 0 && a.getAreaValue() > 0 ? p.getAskingPrice() / a.getAreaValue() : 0);
                    a.setTotalPrice(p.getAskingPrice());
                    areas.add(a);
                }
                session.setAttribute("sellAreas", areas);
                session.setAttribute("sellProperty", p);
                resp.sendRedirect(req.getContextPath() + "/user/sell/step4");
                break;
            }
            case "/step4": {
                Property p = (Property) session.getAttribute("sellProperty");
                if (p == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }
                // Features
                String[] featureIds = req.getParameterValues("featureId");
                List<Integer> fids = new ArrayList<>();
                List<String> fnames = new ArrayList<>();
                if (featureIds != null) {
                    for (String fid : featureIds) fids.add(parseInt(fid));
                }
                // Store feature names for preview
                String[] featureNames = req.getParameterValues("featureName");
                if (featureNames != null) {
                    for (String fn : featureNames) fnames.add(fn);
                }
                session.setAttribute("sellFeatureIds", fids);
                session.setAttribute("sellFeatureNames", fnames);
                // Additional details
                p.setSurveyNumber(req.getParameter("surveyNumber") != null ? req.getParameter("surveyNumber") : p.getSurveyNumber());
                session.setAttribute("sellProperty", p);
                resp.sendRedirect(req.getContextPath() + "/user/sell/step5");
                break;
            }
            case "/step5": {
                Property p = (Property) session.getAttribute("sellProperty");
                if (p == null) { resp.sendRedirect(req.getContextPath() + "/user/sell/step1"); return; }
                p.setStatus("PENDING_REVIEW");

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
                    @SuppressWarnings("unchecked")
                    List<Integer> fids = (List<Integer>) session.getAttribute("sellFeatureIds");
                    if (fids != null && !fids.isEmpty()) {
                        propertyService.saveFeatures(propId, fids);
                    }

                    // ===== SAVE IMAGES =====
                    Collection<Part> parts = req.getParts();
                    List<String> imagePaths = new ArrayList<>();
                    String uploadDir = getServletContext().getRealPath("/uploads/properties/");
                    java.io.File uploadFolder = new java.io.File(uploadDir);
                    if (!uploadFolder.exists()) uploadFolder.mkdirs();

                    for (Part part : parts) {
                        if ("propertyImages".equals(part.getName()) && part.getSize() > 0) {
                            String origName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                            String contentType = part.getContentType();
                            if (contentType != null && contentType.startsWith("image/")) {
                                String fileName = propId + "_" + System.currentTimeMillis() + "_" + origName.replaceAll("[^a-zA-Z0-9._-]", "_");
                                java.nio.file.Path dest = Paths.get(uploadDir, fileName);
                                try (java.io.InputStream in = part.getInputStream()) {
                                    Files.copy(in, dest, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
                                }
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
                    session.removeAttribute("sellFeatureIds");
                    session.removeAttribute("sellFeatureNames");
                    session.setAttribute("flash", "\"" + p.getPropertyName() + "\" submitted for review! Our team will approve it shortly.");
                    resp.sendRedirect(req.getContextPath() + "/user/my-properties/");
                } else {
                    session.setAttribute("flash", "Failed to create property. Please try again.");
                    resp.sendRedirect(req.getContextPath() + "/user/sell/step1");
                }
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
