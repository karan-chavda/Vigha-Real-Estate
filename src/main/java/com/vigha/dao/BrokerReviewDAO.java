package com.vigha.dao;

import com.vigha.model.BrokerReview;
import com.vigha.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BrokerReviewDAO {

    public int create(BrokerReview r) {
        String sql = "INSERT INTO broker_reviews (broker_user_id, reviewer_id, rating, review_text) VALUES (?,?,?,?) " +
                "ON DUPLICATE KEY UPDATE rating=VALUES(rating), review_text=VALUES(review_text)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, r.getBrokerUserId());
            ps.setInt(2, r.getReviewerId());
            ps.setInt(3, r.getRating());
            ps.setString(4, r.getReviewText());
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public List<BrokerReview> findByBroker(int brokerUserId) {
        List<BrokerReview> list = new ArrayList<>();
        String sql = "SELECT r.*, CONCAT(u.first_name,' ',u.last_name) as reviewer_name " +
                "FROM broker_reviews r JOIN users u ON r.reviewer_id = u.user_id " +
                "WHERE r.broker_user_id = ? ORDER BY r.created_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, brokerUserId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                BrokerReview r = new BrokerReview();
                r.setReviewId(rs.getInt("review_id"));
                r.setBrokerUserId(rs.getInt("broker_user_id"));
                r.setReviewerId(rs.getInt("reviewer_id"));
                r.setRating(rs.getInt("rating"));
                r.setReviewText(rs.getString("review_text"));
                r.setCreatedAt(rs.getTimestamp("created_at"));
                r.setReviewerName(rs.getString("reviewer_name"));
                list.add(r);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public double getAverageRating(int brokerUserId) {
        String sql = "SELECT AVG(rating) FROM broker_reviews WHERE broker_user_id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, brokerUserId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    public int getReviewCount(int brokerUserId) {
        String sql = "SELECT COUNT(*) FROM broker_reviews WHERE broker_user_id=?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, brokerUserId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }
}
