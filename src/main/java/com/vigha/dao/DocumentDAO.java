package com.vigha.dao;

import com.vigha.model.PropertyDocument;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DocumentDAO {

    public int upload(PropertyDocument doc) {
        String sql = "INSERT INTO property_documents (property_id, uploaded_by, file_name, file_path, file_type, file_size, access_level, description) VALUES (?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, doc.getPropertyId());
            ps.setInt(2, doc.getUploadedBy());
            ps.setString(3, doc.getFileName());
            ps.setString(4, doc.getFilePath());
            ps.setString(5, doc.getFileType());
            ps.setLong(6, doc.getFileSize());
            ps.setString(7, doc.getAccessLevel() != null ? doc.getAccessLevel() : "PRIVATE");
            ps.setString(8, doc.getDescription());
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public List<PropertyDocument> findByProperty(int propertyId, int requestingUserId) {
        List<PropertyDocument> list = new ArrayList<>();
        String sql = "SELECT pd.*, CONCAT(u.first_name,' ',u.last_name) as uploader_name FROM property_documents pd " +
                     "JOIN users u ON pd.uploaded_by = u.user_id WHERE pd.property_id = ? AND " +
                     "(pd.access_level = 'PUBLIC' OR pd.uploaded_by = ? OR " +
                     "EXISTS (SELECT 1 FROM document_access da WHERE da.document_id = pd.document_id AND da.user_id = ?)) " +
                     "ORDER BY pd.created_at DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ps.setInt(2, requestingUserId);
            ps.setInt(3, requestingUserId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapDoc(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<PropertyDocument> findByPropertyOwner(int propertyId) {
        List<PropertyDocument> list = new ArrayList<>();
        String sql = "SELECT pd.*, CONCAT(u.first_name,' ',u.last_name) as uploader_name FROM property_documents pd " +
                     "JOIN users u ON pd.uploaded_by = u.user_id WHERE pd.property_id = ? ORDER BY pd.created_at DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, propertyId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapDoc(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public PropertyDocument findById(int documentId) {
        String sql = "SELECT pd.*, CONCAT(u.first_name,' ',u.last_name) as uploader_name FROM property_documents pd " +
                     "JOIN users u ON pd.uploaded_by = u.user_id WHERE pd.document_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, documentId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapDoc(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean canAccess(int documentId, int userId) {
        String sql = "SELECT 1 FROM property_documents pd WHERE pd.document_id = ? AND " +
                     "(pd.access_level = 'PUBLIC' OR pd.uploaded_by = ? OR " +
                     "EXISTS (SELECT 1 FROM document_access da WHERE da.document_id = ? AND da.user_id = ?))";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, documentId);
            ps.setInt(2, userId);
            ps.setInt(3, documentId);
            ps.setInt(4, userId);
            return ps.executeQuery().next();
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public void grantAccess(int documentId, int userId, int grantedBy) {
        String sql = "INSERT IGNORE INTO document_access (document_id, user_id, granted_by) VALUES (?,?,?)";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, documentId);
            ps.setInt(2, userId);
            ps.setInt(3, grantedBy);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public void revokeAccess(int documentId, int userId) {
        String sql = "DELETE FROM document_access WHERE document_id = ? AND user_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, documentId);
            ps.setInt(2, userId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public boolean delete(int documentId) {
        String sql = "DELETE FROM property_documents WHERE document_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, documentId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public void updateAccessLevel(int documentId, String accessLevel) {
        String sql = "UPDATE property_documents SET access_level = ? WHERE document_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, accessLevel);
            ps.setInt(2, documentId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    private PropertyDocument mapDoc(ResultSet rs) throws SQLException {
        PropertyDocument d = new PropertyDocument();
        d.setDocumentId(rs.getInt("document_id"));
        d.setPropertyId(rs.getInt("property_id"));
        d.setUploadedBy(rs.getInt("uploaded_by"));
        try { d.setUploaderName(rs.getString("uploader_name")); } catch (Exception ignored) {}
        d.setFileName(rs.getString("file_name"));
        d.setFilePath(rs.getString("file_path"));
        d.setFileType(rs.getString("file_type"));
        d.setFileSize(rs.getLong("file_size"));
        d.setAccessLevel(rs.getString("access_level"));
        d.setDescription(rs.getString("description"));
        d.setCreatedAt(rs.getTimestamp("created_at"));
        return d;
    }
}
