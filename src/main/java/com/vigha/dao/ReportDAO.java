package com.vigha.dao;

import com.vigha.model.PropertyReport;
import com.vigha.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReportDAO {

    public int create(PropertyReport r) {
        String sql = "INSERT INTO property_reports (property_id, reporter_id, reason, description) VALUES (?,?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, r.getPropertyId());
            ps.setInt(2, r.getReporterId());
            ps.setString(3, r.getReason());
            ps.setString(4, r.getDescription());
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public List<PropertyReport> findAll(String status) {
        List<PropertyReport> list = new ArrayList<>();
        String sql = "SELECT r.*, CONCAT(u.first_name,' ',u.last_name) as reporter_name, p.property_name " +
                "FROM property_reports r " +
                "JOIN users u ON r.reporter_id = u.user_id " +
                "JOIN properties p ON r.property_id = p.property_id " +
                (status != null ? "WHERE r.status = ? " : "") +
                "ORDER BY r.created_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            if (status != null) ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapReport(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public boolean updateStatus(int reportId, String status, String adminNotes) {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("UPDATE property_reports SET status=?, admin_notes=? WHERE report_id=?")) {
            ps.setString(1, status);
            ps.setString(2, adminNotes);
            ps.setInt(3, reportId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int countByProperty(int propertyId) {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM property_reports WHERE property_id=?")) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public boolean hasReported(int propertyId, int userId) {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("SELECT 1 FROM property_reports WHERE property_id=? AND reporter_id=?")) {
            ps.setInt(1, propertyId);
            ps.setInt(2, userId);
            return ps.executeQuery().next();
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int countPending() {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("SELECT COUNT(*) FROM property_reports WHERE status='PENDING'")) {
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private PropertyReport mapReport(ResultSet rs) throws SQLException {
        PropertyReport r = new PropertyReport();
        r.setReportId(rs.getInt("report_id"));
        r.setPropertyId(rs.getInt("property_id"));
        r.setReporterId(rs.getInt("reporter_id"));
        r.setReason(rs.getString("reason"));
        r.setDescription(rs.getString("description"));
        r.setStatus(rs.getString("status"));
        r.setAdminNotes(rs.getString("admin_notes"));
        r.setCreatedAt(rs.getTimestamp("created_at"));
        r.setReporterName(rs.getString("reporter_name"));
        r.setPropertyName(rs.getString("property_name"));
        return r;
    }
}
