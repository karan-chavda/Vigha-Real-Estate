package com.vigha.service;

import com.vigha.dao.PropertyDAO;
import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import java.util.List;
import java.util.Set;

public class PropertyService {
    private final PropertyDAO dao = new PropertyDAO();

    public int create(Property p) { return dao.create(p); }
    public boolean update(Property p) { return dao.update(p); }
    public boolean delete(int id) { return dao.delete(id); }
    public Property findById(int id) { return dao.findById(id); }
    public List<Property> findByUser(int userId) { return dao.findByUser(userId); }
    public List<Property> findAll() { return dao.findAll(); }
    public int countAll() { return dao.countAll(); }
    public int countByStatus(String status) { return dao.countByStatus(status); }
    public int countByUser(int userId) { return dao.countByUser(userId); }
    public void saveAreas(int propertyId, List<PropertyArea> areas) { dao.saveAreas(propertyId, areas); }
    public void saveFeatures(int propertyId, List<Integer> featureIds) { dao.saveFeatures(propertyId, featureIds); }
    // Image management
    public void saveImages(int propertyId, List<String> imagePaths) { dao.saveImages(propertyId, imagePaths); }
    public void saveImage(int propertyId, String imagePath, boolean isPrimary) { dao.saveImage(propertyId, imagePath, isPrimary); }
    public List<String> getImages(int propertyId) { return dao.getImages(propertyId); }
    public void deleteImages(int propertyId) { dao.deleteImages(propertyId); }

    // New methods for advanced features
    public List<Property> findByIds(Set<Integer> ids) { return dao.findByIds(ids); }
    public boolean updateStatus(int propertyId, String status) { return dao.updateStatus(propertyId, status); }
    public List<Property> getRecentlyViewed(int userId, int limit) { return dao.getRecentlyViewed(userId, limit); }
    public void recordRecentlyViewed(int userId, int propertyId) { dao.recordRecentlyViewed(userId, propertyId); }
    public void incrementViewCount(int propertyId) { dao.incrementViewCount(propertyId); }
}

