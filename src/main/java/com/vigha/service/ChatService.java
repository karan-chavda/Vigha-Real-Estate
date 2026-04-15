package com.vigha.service;

import com.vigha.dao.ChatDAO;
import com.vigha.model.ChatConversation;
import com.vigha.model.ChatMessage;
import java.util.List;

public class ChatService {
    private final ChatDAO dao = new ChatDAO();

    public int findOrCreateConversation(int user1, int user2) { return dao.findOrCreateConversation(user1, user2); }
    public List<ChatConversation> getConversations(int userId) { return dao.findConversationsByUser(userId); }
    public List<ChatMessage> getMessages(int conversationId, int limit, int offset) { return dao.getMessages(conversationId, limit, offset); }
    public ChatMessage sendMessage(int conversationId, int senderId, String content, String type) { return dao.sendMessage(conversationId, senderId, content, type); }
    public void markAsRead(int conversationId, int userId) { dao.markAsRead(conversationId, userId); }
    public int getTotalUnreadCount(int userId) { return dao.getTotalUnreadCount(userId); }
    public boolean isParticipant(int conversationId, int userId) { return dao.isParticipant(conversationId, userId); }
}
