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
    private int stateId;
    private int districtId;
    private int talukaId;
    private int villageId;
    private String stateName, districtName, talukaName, villageName;
    private int areaUnitId;
    private String areaUnitName;
    private double minArea;
    private double maxArea;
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
    public int getStateId() { return stateId; }
    public void setStateId(int stateId) { this.stateId = stateId; }
    public int getDistrictId() { return districtId; }
    public void setDistrictId(int districtId) { this.districtId = districtId; }
    public int getTalukaId() { return talukaId; }
    public void setTalukaId(int talukaId) { this.talukaId = talukaId; }
    public int getVillageId() { return villageId; }
    public void setVillageId(int villageId) { this.villageId = villageId; }
    public String getStateName() { return stateName; }
    public void setStateName(String s) { this.stateName = s; }
    public String getDistrictName() { return districtName; }
    public void setDistrictName(String s) { this.districtName = s; }
    public String getTalukaName() { return talukaName; }
    public void setTalukaName(String s) { this.talukaName = s; }
    public String getVillageName() { return villageName; }
    public void setVillageName(String s) { this.villageName = s; }
    public int getAreaUnitId() { return areaUnitId; }
    public void setAreaUnitId(int areaUnitId) { this.areaUnitId = areaUnitId; }
    public String getAreaUnitName() { return areaUnitName; }
    public void setAreaUnitName(String areaUnitName) { this.areaUnitName = areaUnitName; }
    public double getMinArea() { return minArea; }
    public void setMinArea(double minArea) { this.minArea = minArea; }
    public double getMaxArea() { return maxArea; }
    public void setMaxArea(double maxArea) { this.maxArea = maxArea; }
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
