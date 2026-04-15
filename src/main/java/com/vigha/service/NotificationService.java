package com.vigha.service;

import com.vigha.dao.NotificationDAO;
import com.vigha.model.Notification;
import java.util.List;

public class NotificationService {
    private final NotificationDAO dao = new NotificationDAO();

    public void create(int userId, String type, String title, String message, String link) {
        dao.create(new Notification(userId, type, title, message, link));
    }

    public List<Notification> findByUser(int userId, int limit) { return dao.findByUser(userId, limit); }
    public int getUnreadCount(int userId) { return dao.getUnreadCount(userId); }
    public void markAsRead(int notificationId) { dao.markAsRead(notificationId); }
    public void markAllRead(int userId) { dao.markAllRead(userId); }
}
