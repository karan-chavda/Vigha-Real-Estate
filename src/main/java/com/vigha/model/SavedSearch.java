package com.vigha.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class SavedSearch {
    private int searchId;
    private int userId;
    private String searchName;
    private String keyword;
    private int landTypeId;
    private int cityId;
    private BigDecimal minPrice;
    private BigDecimal maxPrice;
    private boolean active;
    private Timestamp lastNotifiedAt;
    private Timestamp createdAt;
    // Transient
    private String landTypeName;
    private String cityName;

    public SavedSearch() {}

    public int getSearchId() { return searchId; }
    public void setSearchId(int searchId) { this.searchId = searchId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getSearchName() { return searchName; }
    public void setSearchName(String searchName) { this.searchName = searchName; }
    public String getKeyword() { return keyword; }
    public void setKeyword(String keyword) { this.keyword = keyword; }
    public int getLandTypeId() { return landTypeId; }
    public void setLandTypeId(int landTypeId) { this.landTypeId = landTypeId; }
    public int getCityId() { return cityId; }
    public void setCityId(int cityId) { this.cityId = cityId; }
    /** @deprecated Use getCityId() */
    public int getDistrictId() { return cityId; }
    public void setDistrictId(int id) { this.cityId = id; }
    public BigDecimal getMinPrice() { return minPrice; }
    public void setMinPrice(BigDecimal minPrice) { this.minPrice = minPrice; }
    public BigDecimal getMaxPrice() { return maxPrice; }
    public void setMaxPrice(BigDecimal maxPrice) { this.maxPrice = maxPrice; }
    public boolean isActive() { return active; }
    public void setActive(boolean active) { this.active = active; }
    public Timestamp getLastNotifiedAt() { return lastNotifiedAt; }
    public void setLastNotifiedAt(Timestamp lastNotifiedAt) { this.lastNotifiedAt = lastNotifiedAt; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public String getLandTypeName() { return landTypeName; }
    public void setLandTypeName(String landTypeName) { this.landTypeName = landTypeName; }
    public String getCityName() { return cityName; }
    public void setCityName(String cityName) { this.cityName = cityName; }
    /** @deprecated Use getCityName() */
    public String getDistrictName() { return cityName; }
    public void setDistrictName(String n) { this.cityName = n; }
}
