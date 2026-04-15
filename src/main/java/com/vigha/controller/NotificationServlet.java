package com.vigha.controller;

import com.vigha.model.Notification;
import com.vigha.model.User;
import com.vigha.service.NotificationService;
import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/user/notifications")
public class NotificationServlet extends HttpServlet {
    private final NotificationService notifService = new NotificationService();
    private final Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String format = req.getParameter("format");

        if ("json".equals(format)) {
            // AJAX endpoint
            List<Notification> notifs = notifService.findByUser(user.getUserId(), 20);
            int unread = notifService.getUnreadCount(user.getUserId());
            Map<String, Object> result = new HashMap<>();
            result.put("notifications", notifs);
            result.put("unreadCount", unread);
            resp.setContentType("application/json;charset=UTF-8");
            resp.getWriter().write(gson.toJson(result));
        } else {
            List<Notification> notifs = notifService.findByUser(user.getUserId(), 50);
            req.setAttribute("notifications", notifs);
            req.setAttribute("unreadCount", notifService.getUnreadCount(user.getUserId()));
            req.getRequestDispatcher("/WEB-INF/jsp/user/notifications.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String action = req.getParameter("action");

        if ("markRead".equals(action)) {
            int notifId = parseInt(req.getParameter("id"));
            notifService.markAsRead(notifId);
        } else if ("markAllRead".equals(action)) {
            notifService.markAllRead(user.getUserId());
        }

        resp.setContentType("application/json;charset=UTF-8");
        resp.getWriter().write("{\"success\":true}");
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
