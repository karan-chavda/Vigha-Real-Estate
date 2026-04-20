package com.vigha.dao;

import com.vigha.model.PropertyInquiry;
import com.vigha.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InquiryDAO {

    public int create(PropertyInquiry inq) {
        String sql = "INSERT INTO property_inquiries (property_id, sender_id, owner_id, message, phone, inquiry_type) VALUES (?,?,?,?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, inq.getPropertyId());
            ps.setInt(2, inq.getSenderId());
            ps.setInt(3, inq.getOwnerId());
            ps.setString(4, inq.getMessage());
            ps.setString(5, inq.getPhone());
            ps.setString(6, inq.getInquiryType() != null ? inq.getInquiryType() : "GENERAL");
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public List<PropertyInquiry> findByOwner(int ownerId) {
        List<PropertyInquiry> list = new ArrayList<>();
        String sql = "SELECT i.*, CONCAT(su.first_name,' ',su.last_name) as sender_name, su.email as sender_email, " +
                "p.property_name FROM property_inquiries i " +
                "JOIN users su ON i.sender_id = su.user_id " +
                "JOIN properties p ON i.property_id = p.property_id " +
                "WHERE i.owner_id = ? ORDER BY i.created_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, ownerId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapInquiry(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<PropertyInquiry> findByProperty(int propertyId) {
        List<PropertyInquiry> list = new ArrayList<>();
        String sql = "SELECT i.*, CONCAT(su.first_name,' ',su.last_name) as sender_name, su.email as sender_email, " +
                "p.property_name FROM property_inquiries i " +
                "JOIN users su ON i.sender_id = su.user_id " +
                "JOIN properties p ON i.property_id = p.property_id " +
                "WHERE i.property_id = ? ORDER BY i.created_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapInquiry(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<PropertyInquiry> findBySender(int senderId) {
        List<PropertyInquiry> list = new ArrayList<>();
        String sql = "SELECT i.*, CONCAT(su.first_name,' ',su.last_name) as sender_name, su.email as sender_email, " +
                "p.property_name FROM property_inquiries i " +
                "JOIN users su ON i.sender_id = su.user_id " +
                "JOIN properties p ON i.property_id = p.property_id " +
                "WHERE i.sender_id = ? ORDER BY i.created_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, senderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapInquiry(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean updateStatus(int inquiryId, String status) {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("UPDATE property_inquiries SET status=? WHERE inquiry_id=?")) {
            ps.setString(1, status);
            ps.setInt(2, inquiryId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int countByOwner(int ownerId, String status) {
        String sql = "SELECT COUNT(*) FROM property_inquiries WHERE owner_id=?" + (status != null ? " AND status=?" : "");
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, ownerId);
            if (status != null) ps.setString(2, status);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private PropertyInquiry mapInquiry(ResultSet rs) throws SQLException {
        PropertyInquiry i = new PropertyInquiry();
        i.setInquiryId(rs.getInt("inquiry_id"));
        i.setPropertyId(rs.getInt("property_id"));
        i.setSenderId(rs.getInt("sender_id"));
        i.setOwnerId(rs.getInt("owner_id"));
        i.setMessage(rs.getString("message"));
        i.setPhone(rs.getString("phone"));
        i.setInquiryType(rs.getString("inquiry_type"));
        i.setStatus(rs.getString("status"));
        i.setCreatedAt(rs.getTimestamp("created_at"));
        i.setSenderName(rs.getString("sender_name"));
        i.setSenderEmail(rs.getString("sender_email"));
        i.setPropertyName(rs.getString("property_name"));
        return i;
    }
}
