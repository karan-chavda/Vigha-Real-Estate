package com.vigha.dao;

import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

public class PropertyDAO {

    private static final String BASE_SELECT =
            "SELECT p.*, lt.type_name, " +
            "co.country_name, sp.sp_name, ci.city_name, lo.locality_name, " +
            "CONCAT(u.first_name,' ',u.last_name) as owner_name " +
            "FROM properties p " +
            "JOIN land_types lt ON p.land_type_id = lt.land_type_id " +
            "JOIN users u ON p.user_id = u.user_id " +
            "LEFT JOIN countries co ON p.country_id = co.country_id " +
            "LEFT JOIN states_provinces sp ON p.sp_id = sp.sp_id " +
            "LEFT JOIN cities ci ON p.city_id = ci.city_id " +
            "LEFT JOIN localities lo ON p.locality_id = lo.locality_id ";

    public int create(Property p) {
        String sql = "INSERT INTO properties (user_id, land_type_id, property_name, survey_number, description, " +
                "country_id, sp_id, city_id, locality_id, address_line, " +
                "currency_code, currency_symbol, asking_price, is_negotiable, status) " +
                "VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, p.getUserId());
            ps.setInt(2, p.getLandTypeId());
            ps.setString(3, p.getPropertyName());
            ps.setString(4, p.getSurveyNumber());
            ps.setString(5, p.getDescription());
            setNullableInt(ps, 6, p.getCountryId());
            setNullableInt(ps, 7, p.getSpId());
            setNullableInt(ps, 8, p.getCityId());
            setNullableInt(ps, 9, p.getLocalityId());
            ps.setString(10, p.getAddressLine());
            ps.setString(11, p.getCurrencyCode() != null ? p.getCurrencyCode() : "INR");
            ps.setString(12, p.getCurrencySymbol() != null ? p.getCurrencySymbol() : "₹");
            ps.setDouble(13, p.getAskingPrice());
            ps.setBoolean(14, p.isNegotiable());
            ps.setString(15, p.getStatus() != null ? p.getStatus() : "PENDING_REVIEW");
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public boolean update(Property p) {
        String sql = "UPDATE properties SET land_type_id=?, property_name=?, survey_number=?, description=?, " +
                "country_id=?, sp_id=?, city_id=?, locality_id=?, address_line=?, " +
                "currency_code=?, currency_symbol=?, asking_price=?, is_negotiable=?, status=? " +
                "WHERE property_id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getLandTypeId());
            ps.setString(2, p.getPropertyName());
            ps.setString(3, p.getSurveyNumber());
            ps.setString(4, p.getDescription());
            setNullableInt(ps, 5, p.getCountryId());
            setNullableInt(ps, 6, p.getSpId());
            setNullableInt(ps, 7, p.getCityId());
            setNullableInt(ps, 8, p.getLocalityId());
            ps.setString(9, p.getAddressLine());
            ps.setString(10, p.getCurrencyCode());
            ps.setString(11, p.getCurrencySymbol());
            ps.setDouble(12, p.getAskingPrice());
            ps.setBoolean(13, p.isNegotiable());
            ps.setString(14, p.getStatus());
            ps.setInt(15, p.getPropertyId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(int propertyId) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("DELETE FROM properties WHERE property_id = ?")) {
            ps.setInt(1, propertyId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public Property findById(int propertyId) {
        String sql = BASE_SELECT + "WHERE p.property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Property p = mapProperty(rs);
                p.setAreas(getAreas(propertyId));
                p.setFeatureNames(getFeatureNames(propertyId));
                p.setImagePaths(getImages(propertyId));
                return p;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public List<Property> findByUser(int userId) {
        String sql = BASE_SELECT + "WHERE p.user_id = ? ORDER BY p.created_at DESC";
        return findByQuery(sql, userId);
    }

    public List<Property> findAll() {
        String sql = BASE_SELECT + "ORDER BY p.created_at DESC";
        return findByQuery(sql, -1);
    }

    public int countAll() {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM properties")) {
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public int countByStatus(String status) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM properties WHERE status = ?")) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public int countByUser(int userId) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM properties WHERE user_id = ?")) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // --- Area & Pricing ---
    public void saveAreas(int propertyId, List<PropertyArea> areas) {
        try (Connection conn = DBUtil.getConnection()) {
            try (PreparedStatement del = conn.prepareStatement("DELETE FROM property_areas WHERE property_id = ?")) {
                del.setInt(1, propertyId);
                del.executeUpdate();
            }
            String sql = "INSERT INTO property_areas (property_id, unit_id, area_value, price_per_unit, total_price) VALUES (?,?,?,?,?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                for (PropertyArea a : areas) {
                    ps.setInt(1, propertyId);
                    ps.setInt(2, a.getUnitId());
                    ps.setDouble(3, a.getAreaValue());
                    ps.setDouble(4, a.getPricePerUnit());
                    ps.setDouble(5, a.getTotalPrice());
                    ps.addBatch();
                }
                ps.executeBatch();
            }
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<PropertyArea> getAreas(int propertyId) {
        List<PropertyArea> list = new ArrayList<>();
        String sql = "SELECT pa.*, au.unit_name FROM property_areas pa JOIN area_units au ON pa.unit_id = au.unit_id WHERE pa.property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                PropertyArea a = new PropertyArea();
                a.setAreaId(rs.getInt("area_id"));
                a.setPropertyId(rs.getInt("property_id"));
                a.setUnitId(rs.getInt("unit_id"));
                a.setUnitName(rs.getString("unit_name"));
                a.setAreaValue(rs.getDouble("area_value"));
                a.setPricePerUnit(rs.getDouble("price_per_unit"));
                a.setTotalPrice(rs.getDouble("total_price"));
                list.add(a);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // Alias for code that calls findAreas
    public List<PropertyArea> findAreas(int propertyId) { return getAreas(propertyId); }

    // --- Features ---
    public void saveFeatures(int propertyId, List<Integer> featureIds) {
        try (Connection conn = DBUtil.getConnection()) {
            try (PreparedStatement del = conn.prepareStatement("DELETE FROM property_features WHERE property_id = ?")) {
                del.setInt(1, propertyId);
                del.executeUpdate();
            }
            String sql = "INSERT INTO property_features (property_id, feature_id) VALUES (?,?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                for (int fid : featureIds) {
                    ps.setInt(1, propertyId);
                    ps.setInt(2, fid);
                    ps.addBatch();
                }
                ps.executeBatch();
            }
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<String> getFeatureNames(int propertyId) {
        List<String> list = new ArrayList<>();
        String sql = "SELECT f.feature_name FROM property_features pf JOIN features f ON pf.feature_id = f.feature_id WHERE pf.property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(rs.getString(1));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Integer> getFeatureIds(int propertyId) {
        List<Integer> list = new ArrayList<>();
        String sql = "SELECT feature_id FROM property_features WHERE property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(rs.getInt(1));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    // ====== IMAGE MANAGEMENT ======

    public void saveImage(int propertyId, String imagePath, boolean isPrimary) {
        String sql = "INSERT INTO property_images (property_id, image_path, is_primary) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ps.setString(2, imagePath);
            ps.setBoolean(3, isPrimary);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public void saveImages(int propertyId, List<String> imagePaths) {
        if (imagePaths == null || imagePaths.isEmpty()) return;
        String sql = "INSERT INTO property_images (property_id, image_path, is_primary) VALUES (?, ?, ?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            for (int i = 0; i < imagePaths.size(); i++) {
                ps.setInt(1, propertyId);
                ps.setString(2, imagePaths.get(i));
                ps.setBoolean(3, i == 0); // first image is primary
                ps.addBatch();
            }
            ps.executeBatch();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<String> getImages(int propertyId) {
        List<String> images = new ArrayList<>();
        String sql = "SELECT image_path FROM property_images WHERE property_id = ? ORDER BY is_primary DESC, uploaded_at ASC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) images.add(rs.getString("image_path"));
        } catch (SQLException e) { e.printStackTrace(); }
        return images;
    }

    public void deleteImages(int propertyId) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("DELETE FROM property_images WHERE property_id = ?")) {
            ps.setInt(1, propertyId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    // ==================== Status & View Management ====================

    public boolean updateStatus(int propertyId, String status) {
        String sql = "UPDATE properties SET status = ?, updated_at = NOW() WHERE property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, propertyId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public void incrementViewCount(int propertyId) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("UPDATE properties SET view_count = view_count + 1 WHERE property_id = ?")) {
            ps.setInt(1, propertyId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
        recordView(propertyId);
    }

    private void recordView(int propertyId) {
        String sql = "INSERT INTO property_views (property_id) VALUES (?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ps.executeUpdate();
        } catch (SQLException e) { /* non-critical */ }
    }

    /** Track recently viewed per user (upsert) */
    public void recordRecentlyViewed(int userId, int propertyId) {
        String sql = "INSERT INTO recently_viewed (user_id, property_id) VALUES (?, ?) " +
                     "ON DUPLICATE KEY UPDATE viewed_at = CURRENT_TIMESTAMP";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, propertyId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    /** Get recently viewed properties for a user */
    public List<Property> getRecentlyViewed(int userId, int limit) {
        List<Property> list = new ArrayList<>();
        String sql = "SELECT p.property_id FROM recently_viewed rv " +
                     "JOIN properties p ON rv.property_id = p.property_id " +
                     "WHERE rv.user_id = ? ORDER BY rv.viewed_at DESC LIMIT ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, limit);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Property p = findById(rs.getInt("property_id"));
                if (p != null) list.add(p);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    /** Find properties by a set of IDs (for favorites page, comparison) */
    public List<Property> findByIds(Set<Integer> ids) {
        List<Property> list = new ArrayList<>();
        if (ids == null || ids.isEmpty()) return list;
        for (int id : ids) {
            Property p = findById(id);
            if (p != null) list.add(p);
        }
        return list;
    }

    // --- Helpers ---
    private List<Property> findByQuery(String sql, int filterParam) {
        List<Property> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            if (filterParam > 0) ps.setInt(1, filterParam);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapProperty(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    private Property mapProperty(ResultSet rs) throws SQLException {
        Property p = new Property();
        p.setPropertyId(rs.getInt("property_id"));
        p.setUserId(rs.getInt("user_id"));
        p.setLandTypeId(rs.getInt("land_type_id"));
        p.setLandTypeName(rs.getString("type_name"));
        p.setPropertyName(rs.getString("property_name"));
        p.setSurveyNumber(rs.getString("survey_number"));
        p.setDescription(rs.getString("description"));
        // Global location
        p.setCountryId(rs.getInt("country_id"));
        p.setSpId(rs.getInt("sp_id"));
        p.setCityId(rs.getInt("city_id"));
        p.setLocalityId(rs.getInt("locality_id"));
        try { p.setAddressLine(rs.getString("address_line")); } catch (Exception ignored) {}
        try { p.setCountryName(rs.getString("country_name")); } catch (Exception ignored) {}
        try { p.setSpName(rs.getString("sp_name")); } catch (Exception ignored) {}
        try { p.setCityName(rs.getString("city_name")); } catch (Exception ignored) {}
        try { p.setLocalityName(rs.getString("locality_name")); } catch (Exception ignored) {}
        // Pricing
        try { p.setCurrencyCode(rs.getString("currency_code")); } catch (Exception ignored) {}
        try { p.setCurrencySymbol(rs.getString("currency_symbol")); } catch (Exception ignored) {}
        try { p.setAskingPrice(rs.getDouble("asking_price")); } catch (Exception ignored) {}
        try { p.setNegotiable(rs.getBoolean("is_negotiable")); } catch (Exception ignored) {}
        // Map
        try { p.setLatitude(rs.getDouble("latitude")); } catch (Exception ignored) {}
        try { p.setLongitude(rs.getDouble("longitude")); } catch (Exception ignored) {}
        // Owner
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
        p.setViewCount(rs.getInt("view_count"));
        p.setStatus(rs.getString("status"));
        p.setCreatedAt(rs.getTimestamp("created_at"));
        p.setUpdatedAt(rs.getTimestamp("updated_at"));
        return p;
    }

    private void setNullableInt(PreparedStatement ps, int index, int value) throws SQLException {
        if (value > 0) ps.setInt(index, value);
        else ps.setNull(index, Types.INTEGER);
    }
}
