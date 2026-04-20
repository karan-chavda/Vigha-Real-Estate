package com.vigha.dao;

import com.vigha.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class FavoritesDAO {

    public boolean addFavorite(int userId, int propertyId) {
        String sql = "INSERT IGNORE INTO favorites (user_id, property_id) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, propertyId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean removeFavorite(int userId, int propertyId) {
        String sql = "DELETE FROM favorites WHERE user_id = ? AND property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, propertyId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean isFavorited(int userId, int propertyId) {
        String sql = "SELECT 1 FROM favorites WHERE user_id = ? AND property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, propertyId);
            return ps.executeQuery().next();
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public List<Integer> getUserFavoriteIds(int userId) {
        List<Integer> ids = new ArrayList<>();
        String sql = "SELECT property_id FROM favorites WHERE user_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) ids.add(rs.getInt("property_id"));
        } catch (SQLException e) { e.printStackTrace(); }
        return ids;
    }

    public Set<Integer> getFavoritePropertyIds(int userId) {
        return new HashSet<>(getUserFavoriteIds(userId));
    }

    public int countByUser(int userId) {
        String sql = "SELECT COUNT(*) FROM favorites WHERE user_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}

