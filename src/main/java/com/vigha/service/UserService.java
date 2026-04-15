package com.vigha.service;

import com.vigha.dao.UserDAO;
import com.vigha.model.User;
import java.util.List;

public class UserService {
    private final UserDAO userDAO = new UserDAO();

    public User authenticate(String email, String password) {
        return userDAO.authenticate(email, password);
    }

    public User findById(int userId) { return userDAO.findById(userId); }
    public User findByEmail(String email) { return userDAO.findByEmail(email); }

    public int register(User user) {
        if (userDAO.findByEmail(user.getEmail()) != null) return -1;
        int userId = userDAO.create(user);
        if (userId > 0 && user.isBroker() && user.getAgencyName() != null) {
            userDAO.createBroker(userId, user.getAgencyName());
        }
        return userId;
    }

    public boolean update(User user) { return userDAO.update(user); }
    public boolean delete(int userId) { return userDAO.delete(userId); }
    public List<User> findAll() { return userDAO.findAll(); }
    public int countAll() { return userDAO.countAll(); }
    public int countBrokers() { return userDAO.countByRole(2); }
    public void updateLastLogin(int userId) { userDAO.updateLastLogin(userId); }
    public boolean updatePassword(int userId, String newPassword) { return userDAO.updatePassword(userId, newPassword); }
    public void updateProfileImage(int userId, String imagePath) { userDAO.updateProfileImage(userId, imagePath); }
}
