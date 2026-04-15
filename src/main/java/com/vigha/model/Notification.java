package com.vigha.model;

import java.sql.Timestamp;

public class Notification {
    private int notificationId;
    private int userId;
    private String notifType; // MATCH_FOUND, MESSAGE_RECEIVED, INTEREST_EXPRESSED, DOCUMENT_SHARED, STATUS_CHANGED
    private String title;
    private String message;
    private String link;
    private boolean read;
    private Timestamp createdAt;

    public Notification() {}

    public Notification(int userId, String notifType, String title, String message, String link) {
        this.userId = userId;
        this.notifType = notifType;
        this.title = title;
        this.message = message;
        this.link = link;
    }

    public int getNotificationId() { return notificationId; }
    public void setNotificationId(int notificationId) { this.notificationId = notificationId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getNotifType() { return notifType; }
    public void setNotifType(String notifType) { this.notifType = notifType; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    public String getLink() { return link; }
    public void setLink(String link) { this.link = link; }
    public boolean isRead() { return read; }
    public void setRead(boolean read) { this.read = read; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public String getIcon() {
        if (notifType == null) return "notifications";
        switch (notifType) {
            case "MATCH_FOUND": return "handshake";
            case "MESSAGE_RECEIVED": return "chat";
            case "INTEREST_EXPRESSED": return "favorite";
            case "DOCUMENT_SHARED": return "folder_shared";
            case "STATUS_CHANGED": return "update";
            default: return "notifications";
        }
    }
}
