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

        // Run matchmaking
        matchService.runMatchmaking();

        // Stats
        req.setAttribute("forSaleCount", propertyService.countByUser(user.getUserId()));
        req.setAttribute("lookingForCount", buyService.countByUser(user.getUserId()));
        req.setAttribute("matchCount", matchService.countMatchesForUser(user.getUserId()));
        req.setAttribute("favoriteCount", favDAO.countByUser(user.getUserId()));

        // My properties (recent 5)
        req.setAttribute("properties", propertyService.findByUser(user.getUserId()));

        // Property recommendations (without searching)
        List<Property> recommendations = searchDAO.getRecommendations(user.getUserId(), 6);
        req.setAttribute("recommendations", recommendations);

        // Recent activity (user's own)
        req.setAttribute("recentActivity", activityLogService.findByUser(user.getUserId(), 5));

        // Unread notifications & messages
        req.setAttribute("unreadNotifs", notifService.getUnreadCount(user.getUserId()));
        req.setAttribute("unreadMessages", chatDAO.getTotalUnreadCount(user.getUserId()));

        req.getRequestDispatcher("/WEB-INF/jsp/user/dashboard.jsp").forward(req, resp);
    }
}
