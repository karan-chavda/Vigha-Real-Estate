package com.vigha.service;

import com.vigha.dao.MatchDAO;
import com.vigha.dao.NotificationDAO;
import com.vigha.model.Notification;

import java.util.List;

public class MatchmakingService {
    private final MatchDAO matchDAO = new MatchDAO();
    private final NotificationDAO notifDAO = new NotificationDAO();

    public void runMatchmaking() {
        matchDAO.runMatchmaking();
    }

    public List<MatchDAO.MatchResult> findMatchesForBuyer(int userId) {
        return matchDAO.findMatchesForBuyer(userId);
    }

    public List<MatchDAO.MatchResult> findMatchesForSeller(int userId) {
        return matchDAO.findMatchesForSeller(userId);
    }

    public void expressInterest(int matchId, int buyerUserId) {
        matchDAO.updateBuyerStatus(matchId, "INTERESTED");
    }

    public void rejectMatch(int matchId) {
        matchDAO.updateBuyerStatus(matchId, "REJECTED");
    }

    public void sellerAccept(int matchId) {
        matchDAO.updateSellerStatus(matchId, "ACCEPTED");
    }

    public void sellerReject(int matchId) {
        matchDAO.updateSellerStatus(matchId, "REJECTED");
    }

    public int countMatchesForUser(int userId) {
        return matchDAO.countMatchesForUser(userId);
    }
}
