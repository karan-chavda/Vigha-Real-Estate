package com.vigha.dao;

import com.vigha.model.BuyRequirement;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BuyRequirementDAO {

    public int create(BuyRequirement b) {
        String sql = "INSERT INTO buy_requirements (user_id, land_type_id, preferred_name, target_zone, additional_requirements, " +
                "country_id, sp_id, city_id, locality_id, area_unit_id, min_area, max_area, currency_code, min_budget, max_budget, " +
                "road_type_id, notes_for_broker, status) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, b.getUserId());
            setNullableInt(ps, 2, b.getLandTypeId());
            ps.setString(3, b.getPreferredName());
            ps.setString(4, b.getTargetZone());
            ps.setString(5, b.getAdditionalRequirements());
            setNullableInt(ps, 6, b.getCountryId());
            setNullableInt(ps, 7, b.getSpId());
            setNullableInt(ps, 8, b.getCityId());
            setNullableInt(ps, 9, b.getLocalityId());
            setNullableInt(ps, 10, b.getAreaUnitId());
            ps.setDouble(11, b.getMinArea());
            ps.setDouble(12, b.getMaxArea());
            ps.setString(13, b.getCurrencyCode() != null ? b.getCurrencyCode() : "INR");
            ps.setDouble(14, b.getMinBudget());
            ps.setDouble(15, b.getMaxBudget());
            setNullableInt(ps, 16, b.getRoadTypeId());
            ps.setString(17, b.getNotesForBroker());
            ps.setString(18, "ACTIVE");
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public void saveFeatures(int reqId, List<Integer> featureIds) {
        try (Connection conn = DBUtil.getConnection()) {
            try (PreparedStatement del = conn.prepareStatement("DELETE FROM buy_requirement_features WHERE requirement_id = ?")) {
                del.setInt(1, reqId);
                del.executeUpdate();
            }
            String sql = "INSERT INTO buy_requirement_features (requirement_id, feature_id) VALUES (?,?)";
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                for (int fid : featureIds) {
                    ps.setInt(1, reqId);
                    ps.setInt(2, fid);
                    ps.addBatch();
                }
                ps.executeBatch();
            }
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<BuyRequirement> findByUser(int userId) {
        List<BuyRequirement> list = new ArrayList<>();
        String sql = "SELECT br.*, lt.type_name as land_type_name FROM buy_requirements br " +
                "LEFT JOIN land_types lt ON br.land_type_id = lt.land_type_id WHERE br.user_id = ? ORDER BY br.created_at DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapReq(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public int countByUser(int userId) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM buy_requirements WHERE user_id = ?")) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public boolean delete(int reqId) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("DELETE FROM buy_requirements WHERE requirement_id = ?")) {
            ps.setInt(1, reqId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    private BuyRequirement mapReq(ResultSet rs) throws SQLException {
        BuyRequirement b = new BuyRequirement();
        b.setRequirementId(rs.getInt("requirement_id"));
        b.setUserId(rs.getInt("user_id"));
        b.setLandTypeId(rs.getInt("land_type_id"));
        try { b.setLandTypeName(rs.getString("land_type_name")); } catch (Exception ignored) {}
        b.setPreferredName(rs.getString("preferred_name"));
        b.setTargetZone(rs.getString("target_zone"));
        b.setAdditionalRequirements(rs.getString("additional_requirements"));
        b.setCountryId(rs.getInt("country_id"));
        b.setSpId(rs.getInt("sp_id"));
        b.setCityId(rs.getInt("city_id"));
        b.setLocalityId(rs.getInt("locality_id"));
        b.setAreaUnitId(rs.getInt("area_unit_id"));
        b.setMinArea(rs.getDouble("min_area"));
        b.setMaxArea(rs.getDouble("max_area"));
        try { b.setCurrencyCode(rs.getString("currency_code")); } catch (Exception ignored) {}
        b.setMinBudget(rs.getDouble("min_budget"));
        b.setMaxBudget(rs.getDouble("max_budget"));
        b.setRoadTypeId(rs.getInt("road_type_id"));
        b.setNotesForBroker(rs.getString("notes_for_broker"));
        b.setStatus(rs.getString("status"));
        b.setCreatedAt(rs.getTimestamp("created_at"));
        return b;
    }

    private void setNullableInt(PreparedStatement ps, int index, int value) throws SQLException {
        if (value > 0) ps.setInt(index, value);
        else ps.setNull(index, Types.INTEGER);
    }
}
