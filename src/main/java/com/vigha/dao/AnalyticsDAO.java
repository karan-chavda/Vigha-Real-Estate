package com.vigha.dao;

import com.vigha.util.DBUtil;
import java.sql.*;
import java.util.*;

/**
 * DAO for market analytics and insights - aggregation queries for charts and dashboards.
 */
public class AnalyticsDAO {

    /** Get average asking price by city for a given land type */
    public List<Map<String, Object>> getAvgPriceByDistrict(int landTypeId) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT ci.city_name as district_name, AVG(p.asking_price) as avg_price, COUNT(DISTINCT p.property_id) as property_count " +
                "FROM properties p " +
                "LEFT JOIN cities ci ON p.city_id = ci.city_id " +
                "WHERE p.status = 'ACTIVE' AND p.asking_price > 0" +
                (landTypeId > 0 ? " AND p.land_type_id = ?" : "") +
                " GROUP BY p.city_id, ci.city_name ORDER BY avg_price DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            if (landTypeId > 0) ps.setInt(1, landTypeId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("districtName", rs.getString("district_name"));
                m.put("avgPrice", rs.getDouble("avg_price"));
                m.put("propertyCount", rs.getInt("property_count"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Get property count by land type */
    public List<Map<String, Object>> getPropertyCountByLandType() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT lt.type_name as land_type, COUNT(*) as cnt FROM properties p " +
                "JOIN land_types lt ON p.land_type_id = lt.land_type_id WHERE p.status = 'ACTIVE' GROUP BY p.land_type_id, lt.type_name ORDER BY cnt DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("landType", rs.getString("land_type"));
                m.put("count", rs.getInt("cnt"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Get daily listing counts for the last N days */
    public List<Map<String, Object>> getListingTrend(int days) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT DATE(created_at) as dt, COUNT(*) as cnt FROM properties " +
                "WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL ? DAY) GROUP BY DATE(created_at) ORDER BY dt";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, days);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("date", rs.getString("dt"));
                m.put("count", rs.getInt("cnt"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Get price range distribution (histogram buckets) using asking_price */
    public List<Map<String, Object>> getPriceDistribution() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT " +
                "CASE " +
                "  WHEN p.asking_price < 100000 THEN 'Under 1L' " +
                "  WHEN p.asking_price < 500000 THEN '1L - 5L' " +
                "  WHEN p.asking_price < 1000000 THEN '5L - 10L' " +
                "  WHEN p.asking_price < 5000000 THEN '10L - 50L' " +
                "  WHEN p.asking_price < 10000000 THEN '50L - 1Cr' " +
                "  ELSE 'Above 1Cr' END as price_range, " +
                "COUNT(*) as cnt " +
                "FROM properties p " +
                "WHERE p.status = 'ACTIVE' AND p.asking_price > 0 " +
                "GROUP BY price_range ORDER BY MIN(p.asking_price)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("range", rs.getString("price_range"));
                m.put("count", rs.getInt("cnt"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Get view count statistics per property (for owner analytics) */
    public List<Map<String, Object>> getPropertyViewTrend(int propertyId, int days) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT DATE(viewed_at) as dt, COUNT(*) as cnt FROM property_views " +
                "WHERE property_id = ? AND viewed_at >= DATE_SUB(CURDATE(), INTERVAL ? DAY) " +
                "GROUP BY DATE(viewed_at) ORDER BY dt";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ps.setInt(2, days);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("date", rs.getString("dt"));
                m.put("views", rs.getInt("cnt"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Get user registration trend */
    public List<Map<String, Object>> getUserGrowth(int days) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT DATE(created_at) as dt, COUNT(*) as cnt FROM users " +
                "WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL ? DAY) AND role_id != 3 GROUP BY DATE(created_at) ORDER BY dt";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, days);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("date", rs.getString("dt"));
                m.put("count", rs.getInt("cnt"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Get most viewed properties */
    public List<Map<String, Object>> getMostViewedProperties(int limit) {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT p.property_id, p.property_name, p.view_count, CONCAT(u.first_name,' ',u.last_name) as owner " +
                "FROM properties p JOIN users u ON p.user_id = u.user_id ORDER BY p.view_count DESC LIMIT ?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("propertyId", rs.getInt("property_id"));
                m.put("propertyName", rs.getString("property_name"));
                m.put("viewCount", rs.getInt("view_count"));
                m.put("owner", rs.getString("owner"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Get properties per city for geographic distribution */
    public List<Map<String, Object>> getGeographicDistribution() {
        List<Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT ci.city_name as district, COUNT(*) as cnt FROM properties p " +
                "LEFT JOIN cities ci ON p.city_id = ci.city_id WHERE p.status='ACTIVE' GROUP BY p.city_id, ci.city_name ORDER BY cnt DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Map<String, Object> m = new HashMap<>();
                m.put("district", rs.getString("district"));
                m.put("count", rs.getInt("cnt"));
                list.add(m);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Count active users (logged in within N days) */
    public int countActiveUsers(int days) {
        String sql = "SELECT COUNT(*) FROM users WHERE last_login_at >= DATE_SUB(CURDATE(), INTERVAL ? DAY) AND role_id != 3";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, days);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** Get total value of all listed properties using asking_price */
    public double getTotalListedValue() {
        String sql = "SELECT COALESCE(SUM(p.asking_price), 0) FROM properties p WHERE p.status='ACTIVE'";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    /** Get auto-suggest results for search */
    public List<Map<String, Object>> autoSuggest(String query, int limit) {
        List<Map<String, Object>> list = new ArrayList<>();
        String like = "%" + query + "%";
        // Properties
        String sql1 = "SELECT property_id as id, property_name as name, 'property' as type FROM properties WHERE property_name LIKE ? AND status='ACTIVE' LIMIT ?";
        // Locations (cities + localities)
        String sql2 = "SELECT city_id as id, city_name as name, 'city' as type FROM cities WHERE city_name LIKE ? LIMIT ?";
        String sql3 = "SELECT locality_id as id, locality_name as name, 'locality' as type FROM localities WHERE locality_name LIKE ? LIMIT ?";
        try (Connection c = DBUtil.getConnection()) {
            try (PreparedStatement ps = c.prepareStatement(sql1)) {
                ps.setString(1, like); ps.setInt(2, limit);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("id", rs.getInt("id")); m.put("name", rs.getString("name")); m.put("type", rs.getString("type"));
                    list.add(m);
                }
            }
            try (PreparedStatement ps = c.prepareStatement(sql2)) {
                ps.setString(1, like); ps.setInt(2, limit);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("id", rs.getInt("id")); m.put("name", rs.getString("name")); m.put("type", rs.getString("type"));
                    list.add(m);
                }
            }
            try (PreparedStatement ps = c.prepareStatement(sql3)) {
                ps.setString(1, like); ps.setInt(2, limit);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    Map<String, Object> m = new HashMap<>();
                    m.put("id", rs.getInt("id")); m.put("name", rs.getString("name")); m.put("type", rs.getString("type"));
                    list.add(m);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}
