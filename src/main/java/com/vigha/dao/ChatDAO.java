package com.vigha.dao;

import com.vigha.model.ChatConversation;
import com.vigha.model.ChatMessage;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ChatDAO {

    public int findOrCreateConversation(int user1, int user2) {
        int low = Math.min(user1, user2);
        int high = Math.max(user1, user2);
        String findSql = "SELECT conversation_id FROM chat_conversations WHERE user1_id = ? AND user2_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(findSql)) {
            ps.setInt(1, low);
            ps.setInt(2, high);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }

        String insertSql = "INSERT INTO chat_conversations (user1_id, user2_id) VALUES (?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, low);
            ps.setInt(2, high);
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public List<ChatConversation> findConversationsByUser(int userId) {
        List<ChatConversation> list = new ArrayList<>();
        String sql = "SELECT cc.*, " +
                "CASE WHEN cc.user1_id = ? THEN CONCAT(u2.first_name,' ',u2.last_name) ELSE CONCAT(u1.first_name,' ',u1.last_name) END as other_name, " +
                "CASE WHEN cc.user1_id = ? THEN u2.user_id ELSE u1.user_id END as other_user_id, " +
                "(SELECT cm.content FROM chat_messages cm WHERE cm.conversation_id = cc.conversation_id ORDER BY cm.created_at DESC LIMIT 1) as last_msg, " +
                "(SELECT COUNT(*) FROM chat_messages cm WHERE cm.conversation_id = cc.conversation_id AND cm.sender_id != ? AND cm.is_read = FALSE) as unread " +
                "FROM chat_conversations cc " +
                "JOIN users u1 ON cc.user1_id = u1.user_id " +
                "JOIN users u2 ON cc.user2_id = u2.user_id " +
                "WHERE cc.user1_id = ? OR cc.user2_id = ? " +
                "ORDER BY COALESCE(cc.last_message_at, cc.created_at) DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ps.setInt(3, userId);
            ps.setInt(4, userId);
            ps.setInt(5, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                ChatConversation c = new ChatConversation();
                c.setConversationId(rs.getInt("conversation_id"));
                c.setUser1Id(rs.getInt("user1_id"));
                c.setUser2Id(rs.getInt("user2_id"));
                c.setLastMessageAt(rs.getTimestamp("last_message_at"));
                c.setCreatedAt(rs.getTimestamp("created_at"));
                String otherName = rs.getString("other_name");
                c.setOtherUserName(otherName);
                c.setOtherUserId(rs.getInt("other_user_id"));
                if (otherName != null && !otherName.isEmpty()) {
                    String[] parts = otherName.trim().split("\\s+");
                    String initials = parts[0].substring(0, 1).toUpperCase();
                    if (parts.length > 1) initials += parts[parts.length - 1].substring(0, 1).toUpperCase();
                    c.setOtherUserInitials(initials);
                }
                c.setLastMessage(rs.getString("last_msg"));
                c.setUnreadCount(rs.getInt("unread"));
                list.add(c);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<ChatMessage> getMessages(int conversationId, int limit, int offset) {
        List<ChatMessage> list = new ArrayList<>();
        String sql = "SELECT cm.*, CONCAT(u.first_name,' ',u.last_name) as sender_name FROM chat_messages cm " +
                     "JOIN users u ON cm.sender_id = u.user_id WHERE cm.conversation_id = ? ORDER BY cm.created_at ASC LIMIT ? OFFSET ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, conversationId);
            ps.setInt(2, limit);
            ps.setInt(3, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapMessage(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public ChatMessage sendMessage(int conversationId, int senderId, String content, String type) {
        String sql = "INSERT INTO chat_messages (conversation_id, sender_id, content, message_type) VALUES (?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, conversationId);
            ps.setInt(2, senderId);
            ps.setString(3, content);
            ps.setString(4, type != null ? type : "TEXT");
            ps.executeUpdate();
            // Update last_message_at
            conn.prepareStatement("UPDATE chat_conversations SET last_message_at = CURRENT_TIMESTAMP WHERE conversation_id = " + conversationId).executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                ChatMessage msg = new ChatMessage();
                msg.setMessageId(rs.getInt(1));
                msg.setConversationId(conversationId);
                msg.setSenderId(senderId);
                msg.setContent(content);
                msg.setMessageType(type != null ? type : "TEXT");
                msg.setCreatedAt(new Timestamp(System.currentTimeMillis()));
                return msg;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public void markAsRead(int conversationId, int userId) {
        String sql = "UPDATE chat_messages SET is_read = TRUE WHERE conversation_id = ? AND sender_id != ? AND is_read = FALSE";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, conversationId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public int getTotalUnreadCount(int userId) {
        String sql = "SELECT COUNT(*) FROM chat_messages cm JOIN chat_conversations cc ON cm.conversation_id = cc.conversation_id " +
                     "WHERE (cc.user1_id = ? OR cc.user2_id = ?) AND cm.sender_id != ? AND cm.is_read = FALSE";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ps.setInt(3, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public boolean isParticipant(int conversationId, int userId) {
        String sql = "SELECT 1 FROM chat_conversations WHERE conversation_id = ? AND (user1_id = ? OR user2_id = ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, conversationId);
            ps.setInt(2, userId);
            ps.setInt(3, userId);
            return ps.executeQuery().next();
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    private ChatMessage mapMessage(ResultSet rs) throws SQLException {
        ChatMessage m = new ChatMessage();
        m.setMessageId(rs.getInt("message_id"));
        m.setConversationId(rs.getInt("conversation_id"));
        m.setSenderId(rs.getInt("sender_id"));
        m.setSenderName(rs.getString("sender_name"));
        m.setContent(rs.getString("content"));
        m.setMessageType(rs.getString("message_type"));
        m.setRead(rs.getBoolean("is_read"));
        m.setCreatedAt(rs.getTimestamp("created_at"));
        return m;
    }
}
