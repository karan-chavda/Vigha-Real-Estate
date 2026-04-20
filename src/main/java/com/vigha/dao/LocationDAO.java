package com.vigha.dao;

import com.vigha.model.DropdownItem;
import com.vigha.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LocationDAO {

    // --- Global location hierarchy ---

    public List<DropdownItem> getCountries() {
        return fetchList("SELECT country_id, country_name FROM countries ORDER BY country_name");
    }

    public List<DropdownItem> getStatesByCountry(int countryId) {
        return fetchListByParent("SELECT sp_id, sp_name FROM states_provinces WHERE country_id = ? ORDER BY sp_name", countryId);
    }

    public List<DropdownItem> getCitiesByState(int spId) {
        return fetchListByParent("SELECT city_id, city_name FROM cities WHERE sp_id = ? ORDER BY city_name", spId);
    }

    public List<DropdownItem> getLocalitiesByCity(int cityId) {
        return fetchListByParent("SELECT locality_id, locality_name FROM localities WHERE city_id = ? ORDER BY locality_name", cityId);
    }

    /** Get currency info for a country (returns DropdownItem with id=countryId, name="CODE|SYMBOL") */
    public String getCurrencyByCountry(int countryId) {
        String sql = "SELECT currency_code, currency_symbol FROM countries WHERE country_id = ?";
        try (Connection conn = DBUtil.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, countryId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getString("currency_code") + "|" + rs.getString("currency_symbol");
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return "USD|$";
    }

    // --- Reference data ---

    public List<DropdownItem> getLandTypes() {
        return fetchList("SELECT land_type_id, type_name FROM land_types ORDER BY land_type_id");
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

    public List<DropdownItem> getCities() {
        return fetchList("SELECT city_id, city_name FROM cities ORDER BY city_name");
    }

    // --- Backward-compatible aliases ---
    /** @deprecated Use getCountries() */
    public List<DropdownItem> getStates() { return getCountries(); }
    /** @deprecated Use getStatesByCountry() */
    public List<DropdownItem> getDistrictsByState(int parentId) { return getStatesByCountry(parentId); }
    /** @deprecated Use getCitiesByState() */
    public List<DropdownItem> getTalukasByDistrict(int parentId) { return getCitiesByState(parentId); }
    /** @deprecated Use getLocalitiesByCity() */
    public List<DropdownItem> getVillagesByTaluka(int parentId) { return getLocalitiesByCity(parentId); }
    /** @deprecated Use getCities() */
    public List<DropdownItem> getDistricts() { return getCities(); }

    // --- Internal helpers ---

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
