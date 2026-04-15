package com.vigha.service;

import com.vigha.dao.DocumentDAO;
import com.vigha.model.PropertyDocument;
import java.util.List;

public class DocumentService {
    private final DocumentDAO dao = new DocumentDAO();

    public int upload(PropertyDocument doc) { return dao.upload(doc); }
    public List<PropertyDocument> findByProperty(int propertyId, int requestingUserId) { return dao.findByProperty(propertyId, requestingUserId); }
    public List<PropertyDocument> findByPropertyOwner(int propertyId) { return dao.findByPropertyOwner(propertyId); }
    public PropertyDocument findById(int documentId) { return dao.findById(documentId); }
    public boolean canAccess(int documentId, int userId) { return dao.canAccess(documentId, userId); }
    public void grantAccess(int documentId, int userId, int grantedBy) { dao.grantAccess(documentId, userId, grantedBy); }
    public void revokeAccess(int documentId, int userId) { dao.revokeAccess(documentId, userId); }
    public boolean delete(int documentId) { return dao.delete(documentId); }
    public void updateAccessLevel(int documentId, String accessLevel) { dao.updateAccessLevel(documentId, accessLevel); }
}
