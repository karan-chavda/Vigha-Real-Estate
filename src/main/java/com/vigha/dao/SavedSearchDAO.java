package com.vigha.dao;

import com.vigha.model.SavedSearch;
import com.vigha.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SavedSearchDAO {

    public int create(SavedSearch s) {
        String sql = "INSERT INTO saved_searches (user_id, search_name, keyword, land_type_id, city_id, min_price, max_price) VALUES (?,?,?,?,?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, s.getUserId());
            ps.setString(2, s.getSearchName());
            ps.setString(3, s.getKeyword());
            ps.setInt(4, s.getLandTypeId());
            ps.setInt(5, s.getCityId());
            ps.setBigDecimal(6, s.getMinPrice());
            ps.setBigDecimal(7, s.getMaxPrice());
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public List<SavedSearch> findByUser(int userId) {
        List<SavedSearch> list = new ArrayList<>();
        String sql = "SELECT s.*, lt.type_name as land_type_name, ci.city_name " +
                "FROM saved_searches s " +
                "LEFT JOIN land_types lt ON s.land_type_id = lt.land_type_id " +
                "LEFT JOIN cities ci ON s.city_id = ci.city_id " +
                "WHERE s.user_id = ? ORDER BY s.created_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                SavedSearch s = new SavedSearch();
                s.setSearchId(rs.getInt("search_id"));
                s.setUserId(rs.getInt("user_id"));
                s.setSearchName(rs.getString("search_name"));
                s.setKeyword(rs.getString("keyword"));
                s.setLandTypeId(rs.getInt("land_type_id"));
                s.setCityId(rs.getInt("city_id"));
                s.setMinPrice(rs.getBigDecimal("min_price"));
                s.setMaxPrice(rs.getBigDecimal("max_price"));
                s.setActive(rs.getBoolean("is_active"));
                s.setLastNotifiedAt(rs.getTimestamp("last_notified_at"));
                s.setCreatedAt(rs.getTimestamp("created_at"));
                try { s.setLandTypeName(rs.getString("land_type_name")); } catch (Exception ignored) {}
                try { s.setCityName(rs.getString("city_name")); } catch (Exception ignored) {}
                list.add(s);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean delete(int searchId, int userId) {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("DELETE FROM saved_searches WHERE search_id=? AND user_id=?")) {
            ps.setInt(1, searchId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean toggleActive(int searchId, int userId) {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("UPDATE saved_searches SET is_active = NOT is_active WHERE search_id=? AND user_id=?")) {
            ps.setInt(1, searchId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    /** Find all active saved searches that match a newly created property */
    public List<SavedSearch> findMatchingSearches(int landTypeId, int cityId, double totalPrice) {
        List<SavedSearch> list = new ArrayList<>();
        String sql = "SELECT s.* FROM saved_searches s " +
                "WHERE s.is_active = TRUE " +
                "AND (s.land_type_id = 0 OR s.land_type_id = ?) " +
                "AND (s.city_id = 0 OR s.city_id = ?) " +
                "AND (s.min_price IS NULL OR s.min_price <= ?) " +
                "AND (s.max_price IS NULL OR s.max_price >= ?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, landTypeId);
            ps.setInt(2, cityId);
            ps.setDouble(3, totalPrice);
            ps.setDouble(4, totalPrice);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                SavedSearch s = new SavedSearch();
                s.setSearchId(rs.getInt("search_id"));
                s.setUserId(rs.getInt("user_id"));
                s.setSearchName(rs.getString("search_name"));
                s.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(s);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}
