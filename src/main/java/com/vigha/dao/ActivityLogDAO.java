package com.vigha.dao;

import com.vigha.model.ActivityLog;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ActivityLogDAO {

    public void log(ActivityLog entry) {
        String sql = "INSERT INTO activity_log (user_id, action, entity_type, entity_id, description, ip_address, user_agent) VALUES (?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            if (entry.getUserId() > 0) ps.setInt(1, entry.getUserId()); else ps.setNull(1, Types.INTEGER);
            ps.setString(2, entry.getAction());
            ps.setString(3, entry.getEntityType());
            if (entry.getEntityId() > 0) ps.setInt(4, entry.getEntityId()); else ps.setNull(4, Types.INTEGER);
            ps.setString(5, entry.getDescription());
            ps.setString(6, entry.getIpAddress());
            ps.setString(7, entry.getUserAgent());
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<ActivityLog> findAll(int limit, int offset) {
        List<ActivityLog> list = new ArrayList<>();
        String sql = "SELECT al.*, CONCAT(u.first_name,' ',u.last_name) as user_name FROM activity_log al " +
                     "LEFT JOIN users u ON al.user_id = u.user_id ORDER BY al.created_at DESC LIMIT ? OFFSET ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ps.setInt(2, offset);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapLog(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<ActivityLog> findByUser(int userId, int limit) {
        List<ActivityLog> list = new ArrayList<>();
        String sql = "SELECT al.*, CONCAT(u.first_name,' ',u.last_name) as user_name FROM activity_log al " +
                     "LEFT JOIN users u ON al.user_id = u.user_id WHERE al.user_id = ? ORDER BY al.created_at DESC LIMIT ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapLog(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public int countAll() {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM activity_log")) {
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private ActivityLog mapLog(ResultSet rs) throws SQLException {
        ActivityLog a = new ActivityLog();
        a.setLogId(rs.getInt("log_id"));
        a.setUserId(rs.getInt("user_id"));
        try { a.setUserName(rs.getString("user_name")); } catch (Exception ignored) {}
        a.setAction(rs.getString("action"));
        a.setEntityType(rs.getString("entity_type"));
        a.setEntityId(rs.getInt("entity_id"));
        a.setDescription(rs.getString("description"));
        a.setIpAddress(rs.getString("ip_address"));
        a.setCreatedAt(rs.getTimestamp("created_at"));
        return a;
    }
}
