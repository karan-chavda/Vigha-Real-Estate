package com.vigha.model;

import java.sql.Timestamp;

public class ChatMessage {
    private int messageId;
    private int conversationId;
    private int senderId;
    private String senderName;
    private String senderInitials;
    private String content;
    private String messageType; // TEXT, IMAGE, SYSTEM
    private boolean read;
    private Timestamp createdAt;

    public int getMessageId() { return messageId; }
    public void setMessageId(int messageId) { this.messageId = messageId; }
    public int getConversationId() { return conversationId; }
    public void setConversationId(int conversationId) { this.conversationId = conversationId; }
    public int getSenderId() { return senderId; }
    public void setSenderId(int senderId) { this.senderId = senderId; }
    public String getSenderName() { return senderName; }
    public void setSenderName(String senderName) { this.senderName = senderName; }
    public String getSenderInitials() { return senderInitials; }
    public void setSenderInitials(String senderInitials) { this.senderInitials = senderInitials; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public String getMessageType() { return messageType; }
    public void setMessageType(String messageType) { this.messageType = messageType; }
    public boolean isRead() { return read; }
    public void setRead(boolean read) { this.read = read; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}
