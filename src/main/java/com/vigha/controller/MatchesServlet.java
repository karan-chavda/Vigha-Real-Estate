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
import java.util.Collections;
import java.util.List;

@WebServlet("/user/matches")
public class MatchesServlet extends HttpServlet {
    private final MatchmakingService matchService = new MatchmakingService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final ChatService chatService = new ChatService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }

        String tab = req.getParameter("tab");
        if (tab == null) tab = "buyer";

        try {
            // Run matchmaking first
            try { matchService.runMatchmaking(); } catch (Exception ignored) {}

            List<MatchDAO.MatchResult> buyerMatches = matchService.findMatchesForBuyer(user.getUserId());
            List<MatchDAO.MatchResult> sellerMatches = matchService.findMatchesForSeller(user.getUserId());

            req.setAttribute("buyerMatches", buyerMatches);
            req.setAttribute("sellerMatches", sellerMatches);
            req.setAttribute("matchCount", buyerMatches.size() + sellerMatches.size());
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("buyerMatches", Collections.emptyList());
            req.setAttribute("sellerMatches", Collections.emptyList());
            req.setAttribute("matchCount", 0);
        }
        req.setAttribute("activeTab", tab);
        req.getRequestDispatcher("/WEB-INF/jsp/user/matches.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String action = req.getParameter("action");
        int matchId = parseInt(req.getParameter("matchId"));

        try {
            if ("interested".equals(action)) {
                matchService.expressInterest(matchId, user.getUserId());
                try { activityLog.log(user.getUserId(), "EXPRESS_INTEREST", "match", matchId, "Expressed interest in a property", req); } catch (Exception ignored) {}
            } else if ("reject".equals(action)) {
                matchService.rejectMatch(matchId);
            } else if ("accept".equals(action)) {
                matchService.sellerAccept(matchId);
                try { activityLog.log(user.getUserId(), "ACCEPT_MATCH", "match", matchId, "Accepted buyer interest", req); } catch (Exception ignored) {}
            } else if ("sellerReject".equals(action)) {
                matchService.sellerReject(matchId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("flash", "Error processing match action.");
        }

        String tab = req.getParameter("tab");
        resp.sendRedirect(req.getContextPath() + "/user/matches?tab=" + (tab != null ? tab : "buyer"));
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
