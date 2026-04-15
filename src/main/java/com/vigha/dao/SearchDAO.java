package com.vigha.dao;

import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SearchDAO {

    private static final String BASE_SELECT =
            "SELECT p.*, lt.type_name, s.state_name, d.district_name, t.taluka_name, v.village_name, " +
            "CONCAT(u.first_name,' ',u.last_name) as owner_name, " +
            "(SELECT MIN(pi.image_path) FROM property_images pi WHERE pi.property_id = p.property_id) as primary_image, " +
            "(SELECT SUM(pa.total_price) FROM property_areas pa WHERE pa.property_id = p.property_id) as total_price, " +
            "(SELECT SUM(pa.area_value) FROM property_areas pa WHERE pa.property_id = p.property_id) as total_area " +
            "FROM properties p " +
            "JOIN land_types lt ON p.land_type_id = lt.land_type_id " +
            "JOIN users u ON p.user_id = u.user_id " +
            "LEFT JOIN states s ON p.state_id = s.state_id " +
            "LEFT JOIN districts d ON p.district_id = d.district_id " +
            "LEFT JOIN talukas t ON p.taluka_id = t.taluka_id " +
            "LEFT JOIN villages v ON p.village_id = v.village_id ";

    /**
     * Full search with keyword + filters (land type, district, price range)
     */
    public List<Property> search(String keyword, String sortBy, int landTypeId, int districtId,
                                  double minPrice, double maxPrice, int limit, int offset) {
        List<Property> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder(BASE_SELECT);
        sql.append("WHERE p.status = 'ACTIVE' ");

        List<Object> params = new ArrayList<>();

        // Keyword search
        if (keyword != null && !keyword.trim().isEmpty()) {
            String kw = "%" + keyword.trim() + "%";
            sql.append("AND (p.property_name LIKE ? OR p.description LIKE ? OR v.village_name LIKE ? OR d.district_name LIKE ? OR lt.type_name LIKE ? OR s.state_name LIKE ?) ");
            for (int i = 0; i < 6; i++) params.add(kw);
        }

        // Filter: land type
        if (landTypeId > 0) {
            sql.append("AND p.land_type_id = ? ");
            params.add(landTypeId);
        }

        // Filter: district
        if (districtId > 0) {
            sql.append("AND p.district_id = ? ");
            params.add(districtId);
        }

        // Filter: price range (using HAVING would be complex, use subquery)
        if (minPrice > 0) {
            sql.append("AND (SELECT COALESCE(SUM(pa2.total_price),0) FROM property_areas pa2 WHERE pa2.property_id = p.property_id) >= ? ");
            params.add(minPrice);
        }
        if (maxPrice > 0) {
            sql.append("AND (SELECT COALESCE(SUM(pa2.total_price),0) FROM property_areas pa2 WHERE pa2.property_id = p.property_id) <= ? ");
            params.add(maxPrice);
        }

        // Sort
        if ("price_asc".equals(sortBy)) sql.append("ORDER BY total_price ASC ");
        else if ("price_desc".equals(sortBy)) sql.append("ORDER BY total_price DESC ");
        else if ("oldest".equals(sortBy)) sql.append("ORDER BY p.created_at ASC ");
        else if ("popular".equals(sortBy)) sql.append("ORDER BY p.view_count DESC ");
        else if ("area_asc".equals(sortBy)) sql.append("ORDER BY total_area ASC ");
        else if ("area_desc".equals(sortBy)) sql.append("ORDER BY total_area DESC ");
        else sql.append("ORDER BY p.created_at DESC ");

        sql.append("LIMIT ? OFFSET ?");
        params.add(limit);
        params.add(offset);

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) ps.setString(i + 1, (String) param);
                else if (param instanceof Integer) ps.setInt(i + 1, (Integer) param);
                else if (param instanceof Double) ps.setDouble(i + 1, (Double) param);
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapSearchResult(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // Backward-compatible overload
    public List<Property> search(String keyword, String sortBy, int limit, int offset) {
        return search(keyword, sortBy, 0, 0, 0, 0, limit, offset);
    }

    public int countSearch(String keyword, int landTypeId, int districtId, double minPrice, double maxPrice) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM properties p " +
                "JOIN land_types lt ON p.land_type_id = lt.land_type_id " +
                "LEFT JOIN states s ON p.state_id = s.state_id " +
                "LEFT JOIN districts d ON p.district_id = d.district_id " +
                "LEFT JOIN villages v ON p.village_id = v.village_id " +
                "WHERE p.status = 'ACTIVE' ");

        List<Object> params = new ArrayList<>();
        if (keyword != null && !keyword.trim().isEmpty()) {
            String kw = "%" + keyword.trim() + "%";
            sql.append("AND (p.property_name LIKE ? OR p.description LIKE ? OR v.village_name LIKE ? OR d.district_name LIKE ? OR lt.type_name LIKE ? OR s.state_name LIKE ?) ");
            for (int i = 0; i < 6; i++) params.add(kw);
        }
        if (landTypeId > 0) { sql.append("AND p.land_type_id = ? "); params.add(landTypeId); }
        if (districtId > 0) { sql.append("AND p.district_id = ? "); params.add(districtId); }
        if (minPrice > 0) { sql.append("AND (SELECT COALESCE(SUM(pa2.total_price),0) FROM property_areas pa2 WHERE pa2.property_id = p.property_id) >= ? "); params.add(minPrice); }
        if (maxPrice > 0) { sql.append("AND (SELECT COALESCE(SUM(pa2.total_price),0) FROM property_areas pa2 WHERE pa2.property_id = p.property_id) <= ? "); params.add(maxPrice); }

        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                Object param = params.get(i);
                if (param instanceof String) ps.setString(i + 1, (String) param);
                else if (param instanceof Integer) ps.setInt(i + 1, (Integer) param);
                else if (param instanceof Double) ps.setDouble(i + 1, (Double) param);
            }
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // Backward-compatible overload
    public int countSearch(String keyword) {
        return countSearch(keyword, 0, 0, 0, 0);
    }

    /**
     * Recommendations for a user based on their buy requirements.
     * Falls back to popular/recent properties.
     */
    public List<Property> getRecommendations(int userId, int limit) {
        List<Property> list = new ArrayList<>();
        String sql = BASE_SELECT +
                "WHERE p.status = 'ACTIVE' AND p.user_id != ? AND " +
                "(p.land_type_id IN (SELECT br.land_type_id FROM buy_requirements br WHERE br.user_id = ? AND br.status = 'ACTIVE') " +
                "OR p.district_id IN (SELECT br.district_id FROM buy_requirements br WHERE br.user_id = ? AND br.status = 'ACTIVE') " +
                "OR p.state_id IN (SELECT br.state_id FROM buy_requirements br WHERE br.user_id = ? AND br.status = 'ACTIVE')) " +
                "ORDER BY p.view_count DESC, p.created_at DESC LIMIT ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId); ps.setInt(2, userId); ps.setInt(3, userId); ps.setInt(4, userId); ps.setInt(5, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapSearchResult(rs));
        } catch (SQLException e) { e.printStackTrace(); }

        if (list.size() < limit) {
            int remaining = limit - list.size();
            String fallbackSql = BASE_SELECT + "WHERE p.status = 'ACTIVE' AND p.user_id != ? ORDER BY p.view_count DESC, p.created_at DESC LIMIT ?";
            try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(fallbackSql)) {
                ps.setInt(1, userId); ps.setInt(2, remaining + list.size());
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    Property p = mapSearchResult(rs);
                    boolean dup = false;
                    for (Property e : list) { if (e.getPropertyId() == p.getPropertyId()) { dup = true; break; } }
                    if (!dup && list.size() < limit) list.add(p);
                }
            } catch (SQLException e) { e.printStackTrace(); }
        }
        return list;
    }

    public List<Property> browse(int limit, int offset) { return search(null, "newest", limit, offset); }

    public int countActive() {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM properties WHERE status = 'ACTIVE'")) {
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public void incrementViewCount(int propertyId) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("UPDATE properties SET view_count = view_count + 1 WHERE property_id = ?")) {
            ps.setInt(1, propertyId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    private Property mapSearchResult(ResultSet rs) throws SQLException {
        Property p = new Property();
        p.setPropertyId(rs.getInt("property_id"));
        p.setUserId(rs.getInt("user_id"));
        p.setLandTypeId(rs.getInt("land_type_id"));
        p.setLandTypeName(rs.getString("type_name"));
        p.setPropertyName(rs.getString("property_name"));
        p.setSurveyNumber(rs.getString("survey_number"));
        p.setDescription(rs.getString("description"));
        p.setStateId(rs.getInt("state_id"));
        p.setDistrictId(rs.getInt("district_id"));
        p.setTalukaId(rs.getInt("taluka_id"));
        p.setVillageId(rs.getInt("village_id"));
        try { p.setStateName(rs.getString("state_name")); } catch (Exception ignored) {}
        try { p.setDistrictName(rs.getString("district_name")); } catch (Exception ignored) {}
        try { p.setTalukaName(rs.getString("taluka_name")); } catch (Exception ignored) {}
        try { p.setVillageName(rs.getString("village_name")); } catch (Exception ignored) {}
        p.setViewCount(rs.getInt("view_count"));
        p.setStatus(rs.getString("status"));
        p.setCreatedAt(rs.getTimestamp("created_at"));
        p.setUpdatedAt(rs.getTimestamp("updated_at"));
        try {
            String on = rs.getString("owner_name");
            p.setOwnerName(on);
            if (on != null && !on.isEmpty()) {
                String[] parts = on.trim().split("\\s+");
                String initials = parts[0].substring(0,1).toUpperCase();
                if (parts.length > 1) initials += parts[parts.length-1].substring(0,1).toUpperCase();
                p.setOwnerInitials(initials);
            }
        } catch (Exception ignored) {}
        try {
            String img = rs.getString("primary_image");
            if (img != null) {
                List<String> imgs = new ArrayList<>();
                imgs.add(img);
                p.setImagePaths(imgs);
            }
        } catch (Exception ignored) {}
        try {
            double tp = rs.getDouble("total_price");
            // Store total price in a transient field via areas
            if (tp > 0) {
                PropertyArea pa = new PropertyArea();
                pa.setTotalPrice(tp);
                try { pa.setAreaValue(rs.getDouble("total_area")); } catch (Exception ignored) {}
                List<PropertyArea> areas = new ArrayList<>();
                areas.add(pa);
                p.setAreas(areas);
            }
        } catch (Exception ignored) {}
        return p;
    }
}
