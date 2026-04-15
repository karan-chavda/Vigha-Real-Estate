package com.vigha.service;

import com.vigha.dao.ActivityLogDAO;
import com.vigha.model.ActivityLog;
import jakarta.servlet.http.HttpServletRequest;

public class ActivityLogService {
    private final ActivityLogDAO dao = new ActivityLogDAO();

    public void log(int userId, String action, String entityType, int entityId, String description, HttpServletRequest req) {
        ActivityLog entry = new ActivityLog(userId, action, entityType, entityId, description);
        if (req != null) {
            entry.setIpAddress(getClientIp(req));
            entry.setUserAgent(req.getHeader("User-Agent"));
        }
        dao.log(entry);
    }

    public void log(int userId, String action, String description, HttpServletRequest req) {
        log(userId, action, null, 0, description, req);
    }

    public java.util.List<ActivityLog> findAll(int limit, int offset) { return dao.findAll(limit, offset); }
    public java.util.List<ActivityLog> findByUser(int userId, int limit) { return dao.findByUser(userId, limit); }
    public int countAll() { return dao.countAll(); }

    private String getClientIp(HttpServletRequest req) {
        String ip = req.getHeader("X-Forwarded-For");
        if (ip == null || ip.isEmpty()) ip = req.getHeader("X-Real-IP");
        if (ip == null || ip.isEmpty()) ip = req.getRemoteAddr();
        return ip;
    }
}
