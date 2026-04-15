package com.vigha.controller;

import com.vigha.dao.LocationDAO;
import com.vigha.model.BuyRequirement;
import com.vigha.model.User;
import com.vigha.service.BuyRequirementService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/user/buy/*")
public class BuyPropertyServlet extends HttpServlet {
    private final BuyRequirementService buyService = new BuyRequirementService();
    private final LocationDAO locationDAO = new LocationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String path = req.getPathInfo();
        if (path == null) path = "/step1";

        switch (path) {
            case "/step1":
                req.setAttribute("landTypes", locationDAO.getLandTypes());
                req.getRequestDispatcher("/WEB-INF/jsp/user/buy-step1.jsp").forward(req, resp);
                break;
            case "/step2":
                req.setAttribute("states", locationDAO.getStates());
                req.getRequestDispatcher("/WEB-INF/jsp/user/buy-step2.jsp").forward(req, resp);
                break;
            case "/step3":
                req.setAttribute("areaUnits", locationDAO.getAreaUnits());
                req.getRequestDispatcher("/WEB-INF/jsp/user/buy-step3.jsp").forward(req, resp);
                break;
            case "/step4":
                req.setAttribute("roadTypes", locationDAO.getRoadTypes());
                req.setAttribute("features", locationDAO.getFeatures());
                req.getRequestDispatcher("/WEB-INF/jsp/user/buy-step4.jsp").forward(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/user/buy/step1");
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
                BuyRequirement b = new BuyRequirement();
                b.setUserId(user.getUserId());
                b.setLandTypeId(parseInt(req.getParameter("landTypeId")));
                b.setPreferredName(req.getParameter("preferredName"));
                b.setTargetZone(req.getParameter("targetZone"));
                b.setAdditionalRequirements(req.getParameter("additionalRequirements"));
                session.setAttribute("buyReq", b);
                resp.sendRedirect(req.getContextPath() + "/user/buy/step2");
                break;
            }
            case "/step2": {
                BuyRequirement b = (BuyRequirement) session.getAttribute("buyReq");
                if (b == null) { resp.sendRedirect(req.getContextPath() + "/user/buy/step1"); return; }
                b.setStateId(parseInt(req.getParameter("stateId")));
                b.setDistrictId(parseInt(req.getParameter("districtId")));
                b.setTalukaId(parseInt(req.getParameter("talukaId")));
                b.setVillageId(parseInt(req.getParameter("villageId")));
                session.setAttribute("buyReq", b);
                resp.sendRedirect(req.getContextPath() + "/user/buy/step3");
                break;
            }
            case "/step3": {
                BuyRequirement b = (BuyRequirement) session.getAttribute("buyReq");
                if (b == null) { resp.sendRedirect(req.getContextPath() + "/user/buy/step1"); return; }
                b.setAreaUnitId(parseInt(req.getParameter("areaUnitId")));
                b.setMinArea(parseDouble(req.getParameter("minArea")));
                b.setMaxArea(parseDouble(req.getParameter("maxArea")));
                b.setMinBudget(parseDouble(req.getParameter("minBudget")));
                b.setMaxBudget(parseDouble(req.getParameter("maxBudget")));
                session.setAttribute("buyReq", b);
                resp.sendRedirect(req.getContextPath() + "/user/buy/step4");
                break;
            }
            case "/step4": {
                BuyRequirement b = (BuyRequirement) session.getAttribute("buyReq");
                if (b == null) { resp.sendRedirect(req.getContextPath() + "/user/buy/step1"); return; }
                b.setRoadTypeId(parseInt(req.getParameter("roadTypeId")));
                b.setNotesForBroker(req.getParameter("notesForBroker"));
                int reqId = buyService.create(b);
                if (reqId > 0) {
                    String[] featureIds = req.getParameterValues("featureId");
                    if (featureIds != null) {
                        List<Integer> fids = new ArrayList<>();
                        for (String fid : featureIds) fids.add(parseInt(fid));
                        buyService.saveFeatures(reqId, fids);
                    }
                    session.removeAttribute("buyReq");
                }
                resp.sendRedirect(req.getContextPath() + "/user/dashboard");
                break;
            }
            default:
                resp.sendRedirect(req.getContextPath() + "/user/buy/step1");
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
    private double parseDouble(String s) {
        try { return Double.parseDouble(s); } catch (Exception e) { return 0; }
    }
}
