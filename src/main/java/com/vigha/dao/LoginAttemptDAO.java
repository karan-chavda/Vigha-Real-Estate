package com.vigha.dao;

import com.vigha.util.DBUtil;
import java.sql.*;

/**
 * DAO for rate limiting login attempts.
 */
public class LoginAttemptDAO {

    public void recordAttempt(String ip, String email, boolean success) {
        String sql = "INSERT INTO login_attempts (ip_address, email, success) VALUES (?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, ip);
            ps.setString(2, email);
            ps.setBoolean(3, success);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public int countFailedAttempts(String ip, int withinMinutes) {
        String sql = "SELECT COUNT(*) FROM login_attempts WHERE ip_address = ? AND success = FALSE AND attempted_at >= DATE_SUB(NOW(), INTERVAL ? MINUTE)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, ip);
            ps.setInt(2, withinMinutes);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public Timestamp getLastAttempt(String ip) {
        String sql = "SELECT MAX(attempted_at) FROM login_attempts WHERE ip_address = ? AND success = FALSE";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, ip);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getTimestamp(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    /** Clean up old attempts (older than 24 hours) */
    public void cleanup() {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("DELETE FROM login_attempts WHERE attempted_at < DATE_SUB(NOW(), INTERVAL 24 HOUR)")) {
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }
}
