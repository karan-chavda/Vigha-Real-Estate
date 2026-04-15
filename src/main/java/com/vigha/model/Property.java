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
    private int stateId;
    private int districtId;
    private int talukaId;
    private int villageId;
    private String stateName;
    private String districtName;
    private String talukaName;
    private String villageName;
    private int viewCount;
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
    public int getStateId() { return stateId; }
    public void setStateId(int stateId) { this.stateId = stateId; }
    public int getDistrictId() { return districtId; }
    public void setDistrictId(int districtId) { this.districtId = districtId; }
    public int getTalukaId() { return talukaId; }
    public void setTalukaId(int talukaId) { this.talukaId = talukaId; }
    public int getVillageId() { return villageId; }
    public void setVillageId(int villageId) { this.villageId = villageId; }
    public String getStateName() { return stateName; }
    public void setStateName(String stateName) { this.stateName = stateName; }
    public String getDistrictName() { return districtName; }
    public void setDistrictName(String districtName) { this.districtName = districtName; }
    public String getTalukaName() { return talukaName; }
    public void setTalukaName(String talukaName) { this.talukaName = talukaName; }
    public String getVillageName() { return villageName; }
    public void setVillageName(String villageName) { this.villageName = villageName; }
    public int getViewCount() { return viewCount; }
    public void setViewCount(int viewCount) { this.viewCount = viewCount; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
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
}
