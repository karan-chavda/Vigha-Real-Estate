package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.model.Property;
import com.vigha.service.PropertyService;
import com.vigha.service.BuyRequirementService;
import com.vigha.service.MatchmakingService;
import com.vigha.service.NotificationService;
import com.vigha.service.ActivityLogService;
import com.vigha.dao.SearchDAO;
import com.vigha.dao.ChatDAO;
import com.vigha.dao.FavoritesDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

@WebServlet("/user/dashboard")
public class DashboardServlet extends HttpServlet {
    private final PropertyService propertyService = new PropertyService();
    private final BuyRequirementService buyService = new BuyRequirementService();
    private final MatchmakingService matchService = new MatchmakingService();
    private final NotificationService notifService = new NotificationService();
    private final ActivityLogService activityLogService = new ActivityLogService();
    private final SearchDAO searchDAO = new SearchDAO();
    private final ChatDAO chatDAO = new ChatDAO();
    private final FavoritesDAO favDAO = new FavoritesDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }

        // Run matchmaking (non-fatal)
        try { matchService.runMatchmaking(); } catch (Exception ignored) {}

        // Stats (each individually wrapped so one failure doesn't kill the dashboard)
        try { req.setAttribute("forSaleCount", propertyService.countByUser(user.getUserId())); }
        catch (Exception e) { req.setAttribute("forSaleCount", 0); }

        try { req.setAttribute("lookingForCount", buyService.countByUser(user.getUserId())); }
        catch (Exception e) { req.setAttribute("lookingForCount", 0); }

        try { req.setAttribute("matchCount", matchService.countMatchesForUser(user.getUserId())); }
        catch (Exception e) { req.setAttribute("matchCount", 0); }

        try { req.setAttribute("favoriteCount", favDAO.countByUser(user.getUserId())); }
        catch (Exception e) { req.setAttribute("favoriteCount", 0); }

        // My properties (recent 5)
        try { req.setAttribute("properties", propertyService.findByUser(user.getUserId())); }
        catch (Exception e) { req.setAttribute("properties", Collections.emptyList()); }

        // Property recommendations
        try { req.setAttribute("recommendations", searchDAO.getRecommendations(user.getUserId(), 6)); }
        catch (Exception e) { req.setAttribute("recommendations", Collections.emptyList()); }

        // Recent activity
        try { req.setAttribute("recentActivity", activityLogService.findByUser(user.getUserId(), 5)); }
        catch (Exception e) { req.setAttribute("recentActivity", Collections.emptyList()); }

        // Unread notifications & messages
        try { req.setAttribute("unreadNotifs", notifService.getUnreadCount(user.getUserId())); }
        catch (Exception e) { req.setAttribute("unreadNotifs", 0); }

        try { req.setAttribute("unreadMessages", chatDAO.getTotalUnreadCount(user.getUserId())); }
        catch (Exception e) { req.setAttribute("unreadMessages", 0); }

        // Recently viewed properties
        try { req.setAttribute("recentlyViewed", propertyService.getRecentlyViewed(user.getUserId(), 4)); }
        catch (Exception e) { req.setAttribute("recentlyViewed", Collections.emptyList()); }

        // Inquiry and visit counts
        try {
            com.vigha.dao.InquiryDAO inquiryDAO = new com.vigha.dao.InquiryDAO();
            req.setAttribute("newInquiries", inquiryDAO.countByOwner(user.getUserId(), "NEW"));
        } catch (Exception e) { req.setAttribute("newInquiries", 0); }

        try {
            com.vigha.dao.VisitDAO visitDAO = new com.vigha.dao.VisitDAO();
            req.setAttribute("pendingVisits", visitDAO.countByOwner(user.getUserId(), "REQUESTED"));
        } catch (Exception e) { req.setAttribute("pendingVisits", 0); }

        req.getRequestDispatcher("/WEB-INF/jsp/user/dashboard.jsp").forward(req, resp);
    }
}
