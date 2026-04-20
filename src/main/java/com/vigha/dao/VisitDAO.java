package com.vigha.dao;

import com.vigha.model.PropertyVisit;
import com.vigha.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VisitDAO {

    public int create(PropertyVisit v) {
        String sql = "INSERT INTO property_visits (property_id, visitor_id, owner_id, visit_date, visit_time, message) VALUES (?,?,?,?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, v.getPropertyId());
            ps.setInt(2, v.getVisitorId());
            ps.setInt(3, v.getOwnerId());
            ps.setDate(4, v.getVisitDate());
            ps.setString(5, v.getVisitTime());
            ps.setString(6, v.getMessage());
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public List<PropertyVisit> findByOwner(int ownerId) {
        return findBy("v.owner_id", ownerId);
    }

    public List<PropertyVisit> findByVisitor(int visitorId) {
        return findBy("v.visitor_id", visitorId);
    }

    public List<PropertyVisit> findByProperty(int propertyId) {
        return findBy("v.property_id", propertyId);
    }

    private List<PropertyVisit> findBy(String column, int value) {
        List<PropertyVisit> list = new ArrayList<>();
        String sql = "SELECT v.*, CONCAT(vis.first_name,' ',vis.last_name) as visitor_name, vis.email as visitor_email, vis.mobile as visitor_phone, " +
                "CONCAT(own.first_name,' ',own.last_name) as owner_name, p.property_name " +
                "FROM property_visits v " +
                "JOIN users vis ON v.visitor_id = vis.user_id " +
                "JOIN users own ON v.owner_id = own.user_id " +
                "JOIN properties p ON v.property_id = p.property_id " +
                "WHERE " + column + " = ? ORDER BY v.visit_date DESC, v.created_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, value);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapVisit(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean updateStatus(int visitId, String status, String ownerNotes) {
        String sql = "UPDATE property_visits SET status=?, owner_notes=? WHERE visit_id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, ownerNotes);
            ps.setInt(3, visitId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int countByOwner(int ownerId, String status) {
        String sql = "SELECT COUNT(*) FROM property_visits WHERE owner_id=?" + (status != null ? " AND status=?" : "");
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, ownerId);
            if (status != null) ps.setString(2, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private PropertyVisit mapVisit(ResultSet rs) throws SQLException {
        PropertyVisit v = new PropertyVisit();
        v.setVisitId(rs.getInt("visit_id"));
        v.setPropertyId(rs.getInt("property_id"));
        v.setVisitorId(rs.getInt("visitor_id"));
        v.setOwnerId(rs.getInt("owner_id"));
        v.setVisitDate(rs.getDate("visit_date"));
        v.setVisitTime(rs.getString("visit_time"));
        v.setMessage(rs.getString("message"));
        v.setStatus(rs.getString("status"));
        v.setOwnerNotes(rs.getString("owner_notes"));
        v.setCreatedAt(rs.getTimestamp("created_at"));
        v.setUpdatedAt(rs.getTimestamp("updated_at"));
        v.setVisitorName(rs.getString("visitor_name"));
        v.setVisitorEmail(rs.getString("visitor_email"));
        v.setVisitorPhone(rs.getString("visitor_phone"));
        v.setOwnerName(rs.getString("owner_name"));
        v.setPropertyName(rs.getString("property_name"));
        return v;
    }
}
