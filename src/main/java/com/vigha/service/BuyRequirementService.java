package com.vigha.service;

import com.vigha.dao.BuyRequirementDAO;
import com.vigha.model.BuyRequirement;
import java.util.List;

public class BuyRequirementService {
    private final BuyRequirementDAO dao = new BuyRequirementDAO();

    public int create(BuyRequirement b) { return dao.create(b); }
    public void saveFeatures(int reqId, List<Integer> featureIds) { dao.saveFeatures(reqId, featureIds); }
    public List<BuyRequirement> findByUser(int userId) { return dao.findByUser(userId); }
    public int countByUser(int userId) { return dao.countByUser(userId); }
    public boolean delete(int reqId) { return dao.delete(reqId); }
}
