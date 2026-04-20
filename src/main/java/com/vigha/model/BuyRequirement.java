package com.vigha.model;

import java.sql.Timestamp;
import java.util.List;
import java.util.ArrayList;

public class BuyRequirement {
    private int requirementId;
    private int userId;
    private int landTypeId;
    private String landTypeName;
    private String preferredName;
    private String targetZone;
    private String additionalRequirements;
    // Global location
    private int countryId;
    private int spId;
    private int cityId;
    private int localityId;
    private String countryName, spName, cityName, localityName;
    private int areaUnitId;
    private String areaUnitName;
    private double minArea;
    private double maxArea;
    private String currencyCode;
    private double minBudget;
    private double maxBudget;
    private int roadTypeId;
    private String roadTypeName;
    private String notesForBroker;
    private String status;
    private Timestamp createdAt;
    private List<Integer> featureIds = new ArrayList<>();
    private List<String> featureNames = new ArrayList<>();

    public int getRequirementId() { return requirementId; }
    public void setRequirementId(int requirementId) { this.requirementId = requirementId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public int getLandTypeId() { return landTypeId; }
    public void setLandTypeId(int landTypeId) { this.landTypeId = landTypeId; }
    public String getLandTypeName() { return landTypeName; }
    public void setLandTypeName(String landTypeName) { this.landTypeName = landTypeName; }
    public String getPreferredName() { return preferredName; }
    public void setPreferredName(String preferredName) { this.preferredName = preferredName; }
    public String getTargetZone() { return targetZone; }
    public void setTargetZone(String targetZone) { this.targetZone = targetZone; }
    public String getAdditionalRequirements() { return additionalRequirements; }
    public void setAdditionalRequirements(String additionalRequirements) { this.additionalRequirements = additionalRequirements; }
    // Global location
    public int getCountryId() { return countryId; }
    public void setCountryId(int countryId) { this.countryId = countryId; }
    public int getSpId() { return spId; }
    public void setSpId(int spId) { this.spId = spId; }
    public int getCityId() { return cityId; }
    public void setCityId(int cityId) { this.cityId = cityId; }
    public int getLocalityId() { return localityId; }
    public void setLocalityId(int localityId) { this.localityId = localityId; }
    public String getCountryName() { return countryName; }
    public void setCountryName(String s) { this.countryName = s; }
    public String getSpName() { return spName; }
    public void setSpName(String s) { this.spName = s; }
    public String getCityName() { return cityName; }
    public void setCityName(String s) { this.cityName = s; }
    public String getLocalityName() { return localityName; }
    public void setLocalityName(String s) { this.localityName = s; }
    // Backward compatibility
    public int getStateId() { return spId; }
    public void setStateId(int id) { this.spId = id; }
    public String getStateName() { return spName; }
    public void setStateName(String s) { this.spName = s; }
    public int getDistrictId() { return cityId; }
    public void setDistrictId(int id) { this.cityId = id; }
    public String getDistrictName() { return cityName; }
    public void setDistrictName(String s) { this.cityName = s; }
    public int getTalukaId() { return localityId; }
    public void setTalukaId(int id) { this.localityId = id; }
    public String getTalukaName() { return localityName; }
    public void setTalukaName(String s) { this.localityName = s; }
    public int getVillageId() { return 0; }
    public void setVillageId(int id) { }
    public String getVillageName() { return null; }
    public void setVillageName(String s) { }

    public int getAreaUnitId() { return areaUnitId; }
    public void setAreaUnitId(int areaUnitId) { this.areaUnitId = areaUnitId; }
    public String getAreaUnitName() { return areaUnitName; }
    public void setAreaUnitName(String areaUnitName) { this.areaUnitName = areaUnitName; }
    public double getMinArea() { return minArea; }
    public void setMinArea(double minArea) { this.minArea = minArea; }
    public double getMaxArea() { return maxArea; }
    public void setMaxArea(double maxArea) { this.maxArea = maxArea; }
    public String getCurrencyCode() { return currencyCode; }
    public void setCurrencyCode(String currencyCode) { this.currencyCode = currencyCode; }
    public double getMinBudget() { return minBudget; }
    public void setMinBudget(double minBudget) { this.minBudget = minBudget; }
    public double getMaxBudget() { return maxBudget; }
    public void setMaxBudget(double maxBudget) { this.maxBudget = maxBudget; }
    public int getRoadTypeId() { return roadTypeId; }
    public void setRoadTypeId(int roadTypeId) { this.roadTypeId = roadTypeId; }
    public String getRoadTypeName() { return roadTypeName; }
    public void setRoadTypeName(String roadTypeName) { this.roadTypeName = roadTypeName; }
    public String getNotesForBroker() { return notesForBroker; }
    public void setNotesForBroker(String notesForBroker) { this.notesForBroker = notesForBroker; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public List<Integer> getFeatureIds() { return featureIds; }
    public void setFeatureIds(List<Integer> featureIds) { this.featureIds = featureIds; }
    public List<String> getFeatureNames() { return featureNames; }
    public void setFeatureNames(List<String> featureNames) { this.featureNames = featureNames; }
}
