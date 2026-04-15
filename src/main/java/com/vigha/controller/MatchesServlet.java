package com.vigha.controller;

import com.vigha.dao.MatchDAO;
import com.vigha.model.User;
import com.vigha.service.MatchmakingService;
import com.vigha.service.ActivityLogService;
import com.vigha.service.ChatService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/matches")
public class MatchesServlet extends HttpServlet {
    private final MatchmakingService matchService = new MatchmakingService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final ChatService chatService = new ChatService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");

        // Run matchmaking first
        matchService.runMatchmaking();

        String tab = req.getParameter("tab");
        if (tab == null) tab = "buyer";

        List<MatchDAO.MatchResult> buyerMatches = matchService.findMatchesForBuyer(user.getUserId());
        List<MatchDAO.MatchResult> sellerMatches = matchService.findMatchesForSeller(user.getUserId());

        req.setAttribute("buyerMatches", buyerMatches);
        req.setAttribute("sellerMatches", sellerMatches);
        req.setAttribute("activeTab", tab);
        req.setAttribute("matchCount", buyerMatches.size() + sellerMatches.size());

        req.getRequestDispatcher("/WEB-INF/jsp/user/matches.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String action = req.getParameter("action");
        int matchId = parseInt(req.getParameter("matchId"));

        if ("interested".equals(action)) {
            matchService.expressInterest(matchId, user.getUserId());
            activityLog.log(user.getUserId(), "EXPRESS_INTEREST", "match", matchId, "Expressed interest in a property", req);
        } else if ("reject".equals(action)) {
            matchService.rejectMatch(matchId);
        } else if ("accept".equals(action)) {
            matchService.sellerAccept(matchId);
            activityLog.log(user.getUserId(), "ACCEPT_MATCH", "match", matchId, "Accepted buyer interest", req);
        } else if ("sellerReject".equals(action)) {
            matchService.sellerReject(matchId);
        }

        resp.sendRedirect(req.getContextPath() + "/user/matches?tab=" + req.getParameter("tab"));
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
