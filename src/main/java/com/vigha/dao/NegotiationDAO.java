package com.vigha.dao;

import com.vigha.model.PriceNegotiation;
import com.vigha.model.PriceNegotiation.NegotiationOffer;
import com.vigha.util.DBUtil;
import java.sql.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class NegotiationDAO {

    public int createNegotiation(int propertyId, int buyerId, int sellerId) {
        String sql = "INSERT INTO price_negotiations (property_id, buyer_id, seller_id) VALUES (?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, propertyId);
            ps.setInt(2, buyerId);
            ps.setInt(3, sellerId);
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public int addOffer(int negotiationId, int offeredBy, BigDecimal amount, String message) {
        String sql = "INSERT INTO negotiation_offers (negotiation_id, offered_by, amount, message) VALUES (?,?,?,?)";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setInt(1, negotiationId);
            ps.setInt(2, offeredBy);
            ps.setBigDecimal(3, amount);
            ps.setString(4, message);
            ps.executeUpdate();
            // Mark all previous offers as SUPERSEDED
            try (PreparedStatement ps2 = c.prepareStatement("UPDATE negotiation_offers SET status='SUPERSEDED' WHERE negotiation_id=? AND offer_id != LAST_INSERT_ID() AND status='PENDING'")) {
                ps2.setInt(1, negotiationId);
                ps2.executeUpdate();
            }
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return -1;
    }

    public boolean acceptOffer(int offerId) {
        try (Connection c = DBUtil.getConnection()) {
            c.setAutoCommit(false);
            try (PreparedStatement ps = c.prepareStatement("UPDATE negotiation_offers SET status='ACCEPTED' WHERE offer_id=?")) {
                ps.setInt(1, offerId);
                ps.executeUpdate();
            }
            // Get negotiation_id and close it
            try (PreparedStatement ps = c.prepareStatement("UPDATE price_negotiations SET status='ACCEPTED' WHERE negotiation_id = (SELECT negotiation_id FROM negotiation_offers WHERE offer_id=?)")) {
                ps.setInt(1, offerId);
                ps.executeUpdate();
            }
            c.commit();
            return true;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean rejectOffer(int offerId) {
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement("UPDATE negotiation_offers SET status='REJECTED' WHERE offer_id=?")) {
            ps.setInt(1, offerId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public PriceNegotiation findById(int negotiationId) {
        String sql = "SELECT n.*, CONCAT(b.first_name,' ',b.last_name) as buyer_name, " +
                "CONCAT(s.first_name,' ',s.last_name) as seller_name, p.property_name, p.currency_symbol " +
                "FROM price_negotiations n " +
                "JOIN users b ON n.buyer_id = b.user_id " +
                "JOIN users s ON n.seller_id = s.user_id " +
                "JOIN properties p ON n.property_id = p.property_id " +
                "WHERE n.negotiation_id = ?";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, negotiationId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                PriceNegotiation n = mapNegotiation(rs);
                n.setOffers(findOffers(negotiationId));
                return n;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public List<PriceNegotiation> findByUser(int userId) {
        List<PriceNegotiation> list = new ArrayList<>();
        String sql = "SELECT n.*, CONCAT(b.first_name,' ',b.last_name) as buyer_name, " +
                "CONCAT(s.first_name,' ',s.last_name) as seller_name, p.property_name, p.currency_symbol " +
                "FROM price_negotiations n " +
                "JOIN users b ON n.buyer_id = b.user_id " +
                "JOIN users s ON n.seller_id = s.user_id " +
                "JOIN properties p ON n.property_id = p.property_id " +
                "WHERE n.buyer_id = ? OR n.seller_id = ? ORDER BY n.updated_at DESC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                PriceNegotiation n = mapNegotiation(rs);
                n.setOffers(findOffers(n.getNegotiationId()));
                list.add(n);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<NegotiationOffer> findOffers(int negotiationId) {
        List<NegotiationOffer> list = new ArrayList<>();
        String sql = "SELECT o.*, CONCAT(u.first_name,' ',u.last_name) as offered_by_name " +
                "FROM negotiation_offers o JOIN users u ON o.offered_by = u.user_id " +
                "WHERE o.negotiation_id = ? ORDER BY o.created_at ASC";
        try (Connection c = DBUtil.getConnection(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, negotiationId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                NegotiationOffer o = new NegotiationOffer();
                o.setOfferId(rs.getInt("offer_id"));
                o.setNegotiationId(rs.getInt("negotiation_id"));
                o.setOfferedBy(rs.getInt("offered_by"));
                o.setAmount(rs.getBigDecimal("amount"));
                o.setMessage(rs.getString("message"));
                o.setStatus(rs.getString("status"));
                o.setCreatedAt(rs.getTimestamp("created_at"));
                o.setOfferedByName(rs.getString("offered_by_name"));
                list.add(o);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    private PriceNegotiation mapNegotiation(ResultSet rs) throws SQLException {
        PriceNegotiation n = new PriceNegotiation();
        n.setNegotiationId(rs.getInt("negotiation_id"));
        n.setPropertyId(rs.getInt("property_id"));
        n.setBuyerId(rs.getInt("buyer_id"));
        n.setSellerId(rs.getInt("seller_id"));
        n.setStatus(rs.getString("status"));
        n.setCreatedAt(rs.getTimestamp("created_at"));
        n.setUpdatedAt(rs.getTimestamp("updated_at"));
        n.setBuyerName(rs.getString("buyer_name"));
        n.setSellerName(rs.getString("seller_name"));
        n.setPropertyName(rs.getString("property_name"));
        try { n.setCurrencySymbol(rs.getString("currency_symbol")); } catch (Exception ignored) {}
        return n;
    }
}
