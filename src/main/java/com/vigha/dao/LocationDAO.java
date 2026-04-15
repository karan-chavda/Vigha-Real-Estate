package com.vigha.dao;

import com.vigha.model.DropdownItem;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LocationDAO {

    public List<DropdownItem> getStates() {
        return fetchList("SELECT state_id, state_name FROM states ORDER BY state_name");
    }

    public List<DropdownItem> getDistrictsByState(int stateId) {
        return fetchListByParent("SELECT district_id, district_name FROM districts WHERE state_id = ? ORDER BY district_name", stateId);
    }

    public List<DropdownItem> getTalukasByDistrict(int districtId) {
        return fetchListByParent("SELECT taluka_id, taluka_name FROM talukas WHERE district_id = ? ORDER BY taluka_name", districtId);
    }

    public List<DropdownItem> getVillagesByTaluka(int talukaId) {
        return fetchListByParent("SELECT village_id, village_name FROM villages WHERE taluka_id = ? ORDER BY village_name", talukaId);
    }

    public List<DropdownItem> getLandTypes() {
        return fetchList("SELECT land_type_id, type_name FROM land_types ORDER BY type_name");
    }

    public List<DropdownItem> getAreaUnits() {
        return fetchList("SELECT unit_id, unit_name FROM area_units ORDER BY unit_id");
    }

    public List<DropdownItem> getFeatures() {
        return fetchList("SELECT feature_id, feature_name FROM features ORDER BY feature_id");
    }

    public List<DropdownItem> getRoadTypes() {
        return fetchList("SELECT road_type_id, road_name FROM road_types ORDER BY road_type_id");
    }

    public List<DropdownItem> getRoles() {
        return fetchList("SELECT role_id, role_name FROM roles ORDER BY role_id");
    }

    public List<DropdownItem> getDistricts() {
        return fetchList("SELECT district_id, district_name FROM districts ORDER BY district_name");
    }

    private List<DropdownItem> fetchList(String sql) {
        List<DropdownItem> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new DropdownItem(rs.getInt(1), rs.getString(2)));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    private List<DropdownItem> fetchListByParent(String sql, int parentId) {
        List<DropdownItem> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, parentId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new DropdownItem(rs.getInt(1), rs.getString(2)));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}
