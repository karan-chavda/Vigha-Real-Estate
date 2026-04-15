package com.vigha.dao;

import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PropertyDAO {

    public int create(Property p) {
        String sql = "INSERT INTO properties (user_id, land_type_id, property_name, survey_number, description, state_id, district_id, taluka_id, village_id, status) VALUES (?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, p.getUserId());
            ps.setInt(2, p.getLandTypeId());
            ps.setString(3, p.getPropertyName());
            ps.setString(4, p.getSurveyNumber());
            ps.setString(5, p.getDescription());
            setNullableInt(ps, 6, p.getStateId());
            setNullableInt(ps, 7, p.getDistrictId());
            setNullableInt(ps, 8, p.getTalukaId());
            setNullableInt(ps, 9, p.getVillageId());
            ps.setString(10, "ACTIVE");
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public boolean update(Property p) {
        String sql = "UPDATE properties SET land_type_id=?, property_name=?, survey_number=?, description=?, state_id=?, district_id=?, taluka_id=?, village_id=?, status=? WHERE property_id=?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, p.getLandTypeId());
            ps.setString(2, p.getPropertyName());
            ps.setString(3, p.getSurveyNumber());
            ps.setString(4, p.getDescription());
            setNullableInt(ps, 5, p.getStateId());
            setNullableInt(ps, 6, p.getDistrictId());
            setNullableInt(ps, 7, p.getTalukaId());
            setNullableInt(ps, 8, p.getVillageId());
            ps.setString(9, p.getStatus());
            ps.setInt(10, p.getPropertyId());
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
        String sql = "SELECT p.*, lt.type_name, s.state_name, d.district_name, t.taluka_name, v.village_name, " +
                "CONCAT(u.first_name,' ',u.last_name) as owner_name " +
                "FROM properties p " +
                "JOIN land_types lt ON p.land_type_id = lt.land_type_id " +
                "JOIN users u ON p.user_id = u.user_id " +
                "LEFT JOIN states s ON p.state_id = s.state_id " +
                "LEFT JOIN districts d ON p.district_id = d.district_id " +
                "LEFT JOIN talukas t ON p.taluka_id = t.taluka_id " +
                "LEFT JOIN villages v ON p.village_id = v.village_id " +
                "WHERE p.property_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Property p = mapProperty(rs);
                p.setAreas(getAreas(propertyId));
                p.setFeatureNames(getFeatureNames(propertyId));
                return p;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public List<Property> findByUser(int userId) {
        return findByQuery("SELECT p.*, lt.type_name, s.state_name, d.district_name, t.taluka_name, v.village_name, " +
                "CONCAT(u.first_name,' ',u.last_name) as owner_name " +
                "FROM properties p JOIN land_types lt ON p.land_type_id = lt.land_type_id JOIN users u ON p.user_id = u.user_id " +
                "LEFT JOIN states s ON p.state_id = s.state_id LEFT JOIN districts d ON p.district_id = d.district_id " +
                "LEFT JOIN talukas t ON p.taluka_id = t.taluka_id LEFT JOIN villages v ON p.village_id = v.village_id " +
                "WHERE p.user_id = ? ORDER BY p.created_at DESC", userId);
    }

    public List<Property> findAll() {
        return findByQuery("SELECT p.*, lt.type_name, s.state_name, d.district_name, t.taluka_name, v.village_name, " +
                "CONCAT(u.first_name,' ',u.last_name) as owner_name " +
                "FROM properties p JOIN land_types lt ON p.land_type_id = lt.land_type_id JOIN users u ON p.user_id = u.user_id " +
                "LEFT JOIN states s ON p.state_id = s.state_id LEFT JOIN districts d ON p.district_id = d.district_id " +
                "LEFT JOIN talukas t ON p.taluka_id = t.taluka_id LEFT JOIN villages v ON p.village_id = v.village_id " +
                "ORDER BY p.created_at DESC", -1);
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
            conn.prepareStatement("DELETE FROM property_areas WHERE property_id = " + propertyId).executeUpdate();
            String sql = "INSERT INTO property_areas (property_id, unit_id, area_value, price_per_unit, total_price) VALUES (?,?,?,?,?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                for (PropertyArea a : areas) {
                    ps.setInt(1, propertyId);
                    ps.setInt(2, a.getUnitId());
                    ps.setDouble(3, a.getAreaValue());
                    ps.setDouble(4, a.getPricePerUnit());
                    ps.setDouble(5, a.getAreaValue() * a.getPricePerUnit());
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

    // --- Features ---
    public void saveFeatures(int propertyId, List<Integer> featureIds) {
        try (Connection conn = DBUtil.getConnection()) {
            conn.prepareStatement("DELETE FROM property_features WHERE property_id = " + propertyId).executeUpdate();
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
        p.setStateId(rs.getInt("state_id"));
        p.setDistrictId(rs.getInt("district_id"));
        p.setTalukaId(rs.getInt("taluka_id"));
        p.setVillageId(rs.getInt("village_id"));
        try { p.setStateName(rs.getString("state_name")); } catch (Exception ignored) {}
        try { p.setDistrictName(rs.getString("district_name")); } catch (Exception ignored) {}
        try { p.setTalukaName(rs.getString("taluka_name")); } catch (Exception ignored) {}
        try { p.setVillageName(rs.getString("village_name")); } catch (Exception ignored) {}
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
        p.setStatus(rs.getString("status"));
        p.setCreatedAt(rs.getTimestamp("created_at"));
        p.setUpdatedAt(rs.getTimestamp("updated_at"));
        return p;
    }

    private void setNullableInt(PreparedStatement ps, int index, int value) throws SQLException {
        if (value > 0) ps.setInt(index, value);
        else ps.setNull(index, Types.INTEGER);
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
}
