package com.vigha.service;

import com.vigha.dao.PropertyDAO;
import com.vigha.model.Property;
import com.vigha.model.PropertyArea;
import java.util.List;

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
}
