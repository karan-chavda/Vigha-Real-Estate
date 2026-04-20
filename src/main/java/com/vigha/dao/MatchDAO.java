package com.vigha.dao;

import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MatchDAO {

    /**
     * Run matchmaking: for each active buy requirement, find matching properties.
     * Scoring: land_type=25%, location=30%, area=20%, budget=15%, features=10%
     */
    public void runMatchmaking() {
        String reqSql = "SELECT br.*, " +
                "(SELECT GROUP_CONCAT(brf.feature_id) FROM buy_requirement_features brf WHERE brf.requirement_id = br.requirement_id) as feature_list " +
                "FROM buy_requirements br WHERE br.status = 'ACTIVE'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement reqPs = conn.prepareStatement(reqSql);
             ResultSet reqRs = reqPs.executeQuery()) {

            while (reqRs.next()) {
                int reqId = reqRs.getInt("requirement_id");
                int buyerUserId = reqRs.getInt("user_id");
                int reqLandType = reqRs.getInt("land_type_id");
                int reqCountry = reqRs.getInt("country_id");
                int reqSp = reqRs.getInt("sp_id");
                int reqCity = reqRs.getInt("city_id");
                int reqLocality = reqRs.getInt("locality_id");
                double minBudget = reqRs.getDouble("min_budget");
                double maxBudget = reqRs.getDouble("max_budget");
                double minArea = reqRs.getDouble("min_area");
                double maxArea = reqRs.getDouble("max_area");
                String featureListStr = reqRs.getString("feature_list");

                List<Integer> reqFeatures = new ArrayList<>();
                if (featureListStr != null && !featureListStr.isEmpty()) {
                    for (String fid : featureListStr.split(",")) {
                        try { reqFeatures.add(Integer.parseInt(fid.trim())); } catch (Exception ignored) {}
                    }
                }

                // Find all active properties not owned by the buyer
                String propSql = "SELECT p.property_id, p.land_type_id, p.country_id, p.sp_id, p.city_id, p.locality_id, " +
                        "p.asking_price as total_price, " +
                        "(SELECT SUM(pa.area_value) FROM property_areas pa WHERE pa.property_id = p.property_id) as total_area, " +
                        "(SELECT GROUP_CONCAT(pf.feature_id) FROM property_features pf WHERE pf.property_id = p.property_id) as prop_features " +
                        "FROM properties p WHERE p.status = 'ACTIVE' AND p.user_id != ?";
                try (PreparedStatement propPs = conn.prepareStatement(propSql)) {
                    propPs.setInt(1, buyerUserId);
                    ResultSet propRs = propPs.executeQuery();
                    while (propRs.next()) {
                        int propId = propRs.getInt("property_id");
                        double score = 0;

                        // Land type match (25%)
                        if (reqLandType > 0 && propRs.getInt("land_type_id") == reqLandType) score += 25;

                        // Location match (30%) - cascading: locality > city > state > country
                        int locScore = 0;
                        if (reqLocality > 0 && propRs.getInt("locality_id") == reqLocality) locScore = 30;
                        else if (reqCity > 0 && propRs.getInt("city_id") == reqCity) locScore = 22;
                        else if (reqSp > 0 && propRs.getInt("sp_id") == reqSp) locScore = 15;
                        else if (reqCountry > 0 && propRs.getInt("country_id") == reqCountry) locScore = 8;
                        score += locScore;

                        // Area match (20%)
                        double propArea = propRs.getDouble("total_area");
                        if (propArea > 0 && (minArea <= 0 || propArea >= minArea) && (maxArea <= 0 || propArea <= maxArea)) score += 20;
                        else if (propArea > 0 && minArea > 0) {
                            double areaRatio = Math.min(propArea, minArea) / Math.max(propArea, maxArea > 0 ? maxArea : minArea);
                            score += 20 * Math.min(areaRatio, 1.0);
                        }

                        // Budget match (15%)
                        double propPrice = propRs.getDouble("total_price");
                        if (propPrice > 0 && (minBudget <= 0 || propPrice >= minBudget) && (maxBudget <= 0 || propPrice <= maxBudget)) score += 15;
                        else if (propPrice > 0 && maxBudget > 0) {
                            double budgetRatio = Math.min(propPrice, maxBudget) / Math.max(propPrice, maxBudget);
                            score += 15 * Math.min(budgetRatio, 1.0);
                        }

                        // Feature match (10%)
                        if (!reqFeatures.isEmpty()) {
                            String propFeatStr = propRs.getString("prop_features");
                            List<Integer> propFeats = new ArrayList<>();
                            if (propFeatStr != null) {
                                for (String fid : propFeatStr.split(",")) {
                                    try { propFeats.add(Integer.parseInt(fid.trim())); } catch (Exception ignored) {}
                                }
                            }
                            int matched = 0;
                            for (int f : reqFeatures) if (propFeats.contains(f)) matched++;
                            score += 10.0 * matched / reqFeatures.size();
                        } else {
                            score += 5; // neutral bonus
                        }

                        if (score >= 10) {
                            String upsert = "INSERT INTO matches (requirement_id, property_id, match_score, status, buyer_status, seller_status) " +
                                    "VALUES (?,?,?,?,?,?) ON DUPLICATE KEY UPDATE match_score = ?, status = 'NEW'";
                            try (PreparedStatement ups = conn.prepareStatement(upsert)) {
                                ups.setInt(1, reqId);
                                ups.setInt(2, propId);
                                ups.setDouble(3, score);
                                ups.setString(4, "NEW");
                                ups.setString(5, "NEW");
                                ups.setString(6, "NEW");
                                ups.setDouble(7, score);
                                ups.executeUpdate();
                            }
                        }
                    }
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public List<MatchResult> findMatchesForBuyer(int userId) {
        List<MatchResult> list = new ArrayList<>();
        String sql = "SELECT m.*, br.preferred_name as req_name, p.property_name, p.property_id as pid, " +
                "lt.type_name, co.country_name, sp.sp_name, ci.city_name, lo.locality_name, " +
                "CONCAT(u.first_name,' ',u.last_name) as owner_name, " +
                "p.asking_price as total_price, p.currency_symbol " +
                "FROM matches m " +
                "JOIN buy_requirements br ON m.requirement_id = br.requirement_id " +
                "JOIN properties p ON m.property_id = p.property_id " +
                "JOIN land_types lt ON p.land_type_id = lt.land_type_id " +
                "JOIN users u ON p.user_id = u.user_id " +
                "LEFT JOIN countries co ON p.country_id = co.country_id " +
                "LEFT JOIN states_provinces sp ON p.sp_id = sp.sp_id " +
                "LEFT JOIN cities ci ON p.city_id = ci.city_id " +
                "LEFT JOIN localities lo ON p.locality_id = lo.locality_id " +
                "WHERE br.user_id = ? AND p.status = 'ACTIVE' " +
                "ORDER BY m.match_score DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapMatchResult(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<MatchResult> findMatchesForSeller(int userId) {
        List<MatchResult> list = new ArrayList<>();
        String sql = "SELECT m.*, br.preferred_name as req_name, p.property_name, p.property_id as pid, " +
                "lt.type_name, co.country_name, sp.sp_name, ci.city_name, lo.locality_name, " +
                "CONCAT(bu.first_name,' ',bu.last_name) as buyer_name, " +
                "p.asking_price as total_price, p.currency_symbol " +
                "FROM matches m " +
                "JOIN buy_requirements br ON m.requirement_id = br.requirement_id " +
                "JOIN properties p ON m.property_id = p.property_id " +
                "JOIN land_types lt ON p.land_type_id = lt.land_type_id " +
                "JOIN users bu ON br.user_id = bu.user_id " +
                "LEFT JOIN countries co ON p.country_id = co.country_id " +
                "LEFT JOIN states_provinces sp ON p.sp_id = sp.sp_id " +
                "LEFT JOIN cities ci ON p.city_id = ci.city_id " +
                "LEFT JOIN localities lo ON p.locality_id = lo.locality_id " +
                "WHERE p.user_id = ? AND p.status = 'ACTIVE' AND m.buyer_status = 'INTERESTED' " +
                "ORDER BY m.match_score DESC";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                MatchResult mr = mapMatchResult(rs);
                mr.setBuyerName(rs.getString("buyer_name"));
                list.add(mr);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public void updateBuyerStatus(int matchId, String status) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("UPDATE matches SET buyer_status = ? WHERE match_id = ?")) {
            ps.setString(1, status);
            ps.setInt(2, matchId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public void updateSellerStatus(int matchId, String status) {
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement("UPDATE matches SET seller_status = ? WHERE match_id = ?")) {
            ps.setString(1, status);
            ps.setInt(2, matchId);
            ps.executeUpdate();
        } catch (SQLException e) { e.printStackTrace(); }
    }

    public int countMatchesForUser(int userId) {
        String sql = "SELECT COUNT(*) FROM matches m JOIN buy_requirements br ON m.requirement_id = br.requirement_id " +
                     "WHERE br.user_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private MatchResult mapMatchResult(ResultSet rs) throws SQLException {
        MatchResult m = new MatchResult();
        m.setMatchId(rs.getInt("match_id"));
        m.setRequirementId(rs.getInt("requirement_id"));
        m.setPropertyId(rs.getInt("pid"));
        m.setMatchScore(rs.getDouble("match_score"));
        m.setStatus(rs.getString("status"));
        m.setBuyerStatus(rs.getString("buyer_status"));
        m.setSellerStatus(rs.getString("seller_status"));
        m.setPropertyName(rs.getString("property_name"));
        m.setReqName(rs.getString("req_name"));
        m.setLandTypeName(rs.getString("type_name"));
        try { m.setLocationDisplay(
            buildLocation(rs.getString("locality_name"), rs.getString("city_name"),
                          rs.getString("sp_name"), rs.getString("country_name"))); } catch (Exception ignored) {}
        try { m.setOwnerName(rs.getString("owner_name")); } catch (Exception ignored) {}
        m.setTotalPrice(rs.getDouble("total_price"));
        try { m.setCurrencySymbol(rs.getString("currency_symbol")); } catch (Exception ignored) {}
        m.setCreatedAt(rs.getTimestamp("created_at"));
        return m;
    }

    private String buildLocation(String locality, String city, String state, String country) {
        StringBuilder sb = new StringBuilder();
        if (locality != null && !locality.isEmpty()) sb.append(locality);
        if (city != null && !city.isEmpty()) { if (sb.length() > 0) sb.append(", "); sb.append(city); }
        if (state != null && !state.isEmpty()) { if (sb.length() > 0) sb.append(", "); sb.append(state); }
        if (country != null && !country.isEmpty()) { if (sb.length() > 0) sb.append(", "); sb.append(country); }
        return sb.toString();
    }

    // Inner class for match result display
    public static class MatchResult {
        private int matchId, requirementId, propertyId;
        private double matchScore, totalPrice;
        private String status, buyerStatus, sellerStatus;
        private String propertyName, reqName, landTypeName;
        private String locationDisplay;
        private String ownerName, buyerName;
        private String currencySymbol;
        private Timestamp createdAt;

        public int getMatchId() { return matchId; }
        public void setMatchId(int matchId) { this.matchId = matchId; }
        public int getRequirementId() { return requirementId; }
        public void setRequirementId(int requirementId) { this.requirementId = requirementId; }
        public int getPropertyId() { return propertyId; }
        public void setPropertyId(int propertyId) { this.propertyId = propertyId; }
        public double getMatchScore() { return matchScore; }
        public void setMatchScore(double matchScore) { this.matchScore = matchScore; }
        public double getTotalPrice() { return totalPrice; }
        public void setTotalPrice(double totalPrice) { this.totalPrice = totalPrice; }
        public String getStatus() { return status; }
        public void setStatus(String status) { this.status = status; }
        public String getBuyerStatus() { return buyerStatus; }
        public void setBuyerStatus(String buyerStatus) { this.buyerStatus = buyerStatus; }
        public String getSellerStatus() { return sellerStatus; }
        public void setSellerStatus(String sellerStatus) { this.sellerStatus = sellerStatus; }
        public String getPropertyName() { return propertyName; }
        public void setPropertyName(String propertyName) { this.propertyName = propertyName; }
        public String getReqName() { return reqName; }
        public void setReqName(String reqName) { this.reqName = reqName; }
        public String getLandTypeName() { return landTypeName; }
        public void setLandTypeName(String landTypeName) { this.landTypeName = landTypeName; }
        public String getLocationDisplay() { return locationDisplay; }
        public void setLocationDisplay(String locationDisplay) { this.locationDisplay = locationDisplay; }
        // Backward compat
        public String getStateName() { return locationDisplay; }
        public void setStateName(String s) { }
        public String getDistrictName() { return null; }
        public void setDistrictName(String s) { }
        public String getVillageName() { return null; }
        public void setVillageName(String s) { }
        public String getOwnerName() { return ownerName; }
        public void setOwnerName(String ownerName) { this.ownerName = ownerName; }
        public String getBuyerName() { return buyerName; }
        public void setBuyerName(String buyerName) { this.buyerName = buyerName; }
        public Timestamp getCreatedAt() { return createdAt; }
        public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
        public int getScorePercent() { return (int) Math.round(matchScore); }
        public String getCurrencySymbol() { return currencySymbol != null ? currencySymbol : "₹"; }
        public void setCurrencySymbol(String currencySymbol) { this.currencySymbol = currencySymbol; }
        public String getFormattedPrice() {
            if (totalPrice <= 0) return "Price on Request";
            String sym = getCurrencySymbol();
            if (totalPrice >= 10000000) return sym + " " + String.format("%.2f", totalPrice / 10000000) + " Cr";
            if (totalPrice >= 100000) return sym + " " + String.format("%.2f", totalPrice / 100000) + " L";
            return sym + " " + String.format("%,.0f", totalPrice);
        }
    }
}
