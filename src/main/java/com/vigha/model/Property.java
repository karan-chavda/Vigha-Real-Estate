package com.vigha.model;

import java.sql.Timestamp;
import java.util.List;
import java.util.ArrayList;

public class Property {
    private int propertyId;
    private int userId;
    private int landTypeId;
    private String landTypeName;
    private String propertyName;
    private String surveyNumber;
    private String description;
    // Global location
    private int countryId;
    private int spId;
    private int cityId;
    private int localityId;
    private String countryName;
    private String spName;
    private String cityName;
    private String localityName;
    private String addressLine;
    // Pricing
    private String currencyCode;
    private String currencySymbol;
    private double askingPrice;
    private boolean negotiable;
    // Map
    private double latitude;
    private double longitude;
    // Analytics
    private int viewCount;
    // Status
    private String status;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    // Transient
    private String ownerName;
    private String ownerInitials;
    private List<PropertyArea> areas = new ArrayList<>();
    private List<Integer> featureIds = new ArrayList<>();
    private List<String> featureNames = new ArrayList<>();
    private List<String> imagePaths = new ArrayList<>();

    public Property() {}

    // --- Primary fields ---
    public int getPropertyId() { return propertyId; }
    public void setPropertyId(int propertyId) { this.propertyId = propertyId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public int getLandTypeId() { return landTypeId; }
    public void setLandTypeId(int landTypeId) { this.landTypeId = landTypeId; }
    public String getLandTypeName() { return landTypeName; }
    public void setLandTypeName(String landTypeName) { this.landTypeName = landTypeName; }
    public String getPropertyName() { return propertyName; }
    public void setPropertyName(String propertyName) { this.propertyName = propertyName; }
    public String getSurveyNumber() { return surveyNumber; }
    public void setSurveyNumber(String surveyNumber) { this.surveyNumber = surveyNumber; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    // --- Global location ---
    public int getCountryId() { return countryId; }
    public void setCountryId(int countryId) { this.countryId = countryId; }
    public int getSpId() { return spId; }
    public void setSpId(int spId) { this.spId = spId; }
    public int getCityId() { return cityId; }
    public void setCityId(int cityId) { this.cityId = cityId; }
    public int getLocalityId() { return localityId; }
    public void setLocalityId(int localityId) { this.localityId = localityId; }
    public String getCountryName() { return countryName; }
    public void setCountryName(String countryName) { this.countryName = countryName; }
    public String getSpName() { return spName; }
    public void setSpName(String spName) { this.spName = spName; }
    public String getCityName() { return cityName; }
    public void setCityName(String cityName) { this.cityName = cityName; }
    public String getLocalityName() { return localityName; }
    public void setLocalityName(String localityName) { this.localityName = localityName; }
    public String getAddressLine() { return addressLine; }
    public void setAddressLine(String addressLine) { this.addressLine = addressLine; }

    // --- Pricing ---
    public String getCurrencyCode() { return currencyCode; }
    public void setCurrencyCode(String currencyCode) { this.currencyCode = currencyCode; }
    public String getCurrencySymbol() { return currencySymbol; }
    public void setCurrencySymbol(String currencySymbol) { this.currencySymbol = currencySymbol; }
    public double getAskingPrice() { return askingPrice; }
    public void setAskingPrice(double askingPrice) { this.askingPrice = askingPrice; }
    public boolean isNegotiable() { return negotiable; }
    public void setNegotiable(boolean negotiable) { this.negotiable = negotiable; }

    // --- Map ---
    public double getLatitude() { return latitude; }
    public void setLatitude(double latitude) { this.latitude = latitude; }
    public double getLongitude() { return longitude; }
    public void setLongitude(double longitude) { this.longitude = longitude; }

    // --- Analytics & Status ---
    public int getViewCount() { return viewCount; }
    public void setViewCount(int viewCount) { this.viewCount = viewCount; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }

    // --- Transient ---
    public String getOwnerName() { return ownerName; }
    public void setOwnerName(String ownerName) { this.ownerName = ownerName; }
    public String getOwnerInitials() { return ownerInitials; }
    public void setOwnerInitials(String ownerInitials) { this.ownerInitials = ownerInitials; }
    public List<PropertyArea> getAreas() { return areas; }
    public void setAreas(List<PropertyArea> areas) { this.areas = areas; }
    public List<Integer> getFeatureIds() { return featureIds; }
    public void setFeatureIds(List<Integer> featureIds) { this.featureIds = featureIds; }
    public List<String> getFeatureNames() { return featureNames; }
    public void setFeatureNames(List<String> featureNames) { this.featureNames = featureNames; }
    public List<String> getImagePaths() { return imagePaths; }
    public void setImagePaths(List<String> imagePaths) { this.imagePaths = imagePaths; }

    /** Convenience: formatted location string */
    public String getLocationDisplay() {
        StringBuilder sb = new StringBuilder();
        if (localityName != null && !localityName.isEmpty()) sb.append(localityName);
        if (cityName != null && !cityName.isEmpty()) {
            if (sb.length() > 0) sb.append(", ");
            sb.append(cityName);
        }
        if (spName != null && !spName.isEmpty()) {
            if (sb.length() > 0) sb.append(", ");
            sb.append(spName);
        }
        if (countryName != null && !countryName.isEmpty()) {
            if (sb.length() > 0) sb.append(", ");
            sb.append(countryName);
        }
        return sb.length() > 0 ? sb.toString() : "Location not specified";
    }

    /** Convenience: formatted price string */
    public String getFormattedPrice() {
        if (askingPrice <= 0) return "Price on Request";
        String sym = currencySymbol != null ? currencySymbol : "₹";
        if (askingPrice >= 10000000) return sym + " " + String.format("%.2f", askingPrice / 10000000) + " Cr";
        if (askingPrice >= 100000) return sym + " " + String.format("%.2f", askingPrice / 100000) + " L";
        return sym + " " + String.format("%,.0f", askingPrice);
    }

    // === Backward compatibility (old code may still reference these) ===
    /** @deprecated Use getSpId() */
    public int getStateId() { return spId; }
    public void setStateId(int id) { this.spId = id; }
    /** @deprecated Use getSpName() */
    public String getStateName() { return spName; }
    public void setStateName(String n) { this.spName = n; }
    /** @deprecated Use getCityId() */
    public int getDistrictId() { return cityId; }
    public void setDistrictId(int id) { this.cityId = id; }
    /** @deprecated Use getCityName() */
    public String getDistrictName() { return cityName; }
    public void setDistrictName(String n) { this.cityName = n; }
    /** @deprecated Use getLocalityId() or getCityId() */
    public int getTalukaId() { return localityId; }
    public void setTalukaId(int id) { this.localityId = id; }
    /** @deprecated */
    public String getTalukaName() { return localityName; }
    public void setTalukaName(String n) { this.localityName = n; }
    /** @deprecated */
    public int getVillageId() { return 0; }
    public void setVillageId(int id) { /* no-op */ }
    /** @deprecated */
    public String getVillageName() { return null; }
    public void setVillageName(String n) { /* no-op */ }
}
