package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.service.UserService;
import com.vigha.service.PropertyService;
import com.vigha.service.ActivityLogService;
import com.vigha.service.NotificationService;
import com.vigha.dao.ChatDAO;
import com.vigha.dao.InquiryDAO;
import com.vigha.dao.VisitDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;

@WebServlet("/user/profile")
@MultipartConfig(maxFileSize = 5242880) // 5MB
public class ProfileServlet extends HttpServlet {
    private final UserService us = new UserService();
    private final PropertyService ps = new PropertyService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final NotificationService notifService = new NotificationService();
    private final ChatDAO chatDAO = new ChatDAO();
    private final InquiryDAO inquiryDAO = new InquiryDAO();
    private final VisitDAO visitDAO = new VisitDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }

        try { User fresh = us.findById(user.getUserId()); if (fresh != null) req.getSession().setAttribute("loggedInUser", fresh); }
        catch (Exception ignored) {}

        try { req.setAttribute("propertyCount", ps.countByUser(user.getUserId())); }
        catch (Exception e) { req.setAttribute("propertyCount", 0); }

        try { req.setAttribute("unreadNotifs", notifService.getUnreadCount(user.getUserId())); }
        catch (Exception e) { req.setAttribute("unreadNotifs", 0); }

        try { req.setAttribute("unreadMessages", chatDAO.getTotalUnreadCount(user.getUserId())); }
        catch (Exception e) { req.setAttribute("unreadMessages", 0); }

        try { req.setAttribute("inquiryCount", inquiryDAO.countByOwner(user.getUserId(), "NEW")); }
        catch (Exception e) { req.setAttribute("inquiryCount", 0); }

        try { req.setAttribute("visitCount", visitDAO.countByOwner(user.getUserId(), "REQUESTED")); }
        catch (Exception e) { req.setAttribute("visitCount", 0); }

        req.getRequestDispatcher("/WEB-INF/jsp/user/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String action = req.getParameter("action");

        try {
            if ("updateProfile".equals(action)) {
                user.setFirstName(req.getParameter("firstName"));
                user.setLastName(req.getParameter("lastName"));
                user.setMobile(req.getParameter("mobile"));
                us.update(user);
                User fresh = us.findById(user.getUserId());
                req.getSession().setAttribute("loggedInUser", fresh);
                req.getSession().setAttribute("flash", "Profile updated successfully!");
                try { activityLog.log(user.getUserId(), "UPDATE_PROFILE", "Updated profile information", req); } catch (Exception ignored) {}
            } else if ("changePassword".equals(action)) {
                String currentPassword = req.getParameter("currentPassword");
                String newPassword = req.getParameter("newPassword");

                // Verify current password first
                User verified = us.authenticate(user.getEmail(), currentPassword);
                if (verified == null) {
                    req.getSession().setAttribute("flash", "Current password is incorrect.");
                    resp.sendRedirect(req.getContextPath() + "/user/profile");
                    return;
                }

                if (newPassword != null && newPassword.length() >= 8
                        && newPassword.matches(".*[A-Z].*") && newPassword.matches(".*\\d.*")) {
                    us.updatePassword(user.getUserId(), newPassword);
                    req.getSession().setAttribute("flash", "Password changed successfully!");
                    try { activityLog.log(user.getUserId(), "CHANGE_PASSWORD", "Changed password", req); } catch (Exception ignored) {}
                } else {
                    req.getSession().setAttribute("flash", "Password must be at least 8 characters with 1 uppercase and 1 digit.");
                }
            } else if ("uploadImage".equals(action)) {
                Part filePart = req.getPart("profileImage");
                if (filePart != null && filePart.getSize() > 0) {
                    String fileName = System.currentTimeMillis() + "_" + Paths.get(filePart.getSubmittedFileName()).getFileName();
                    String uploadDir = getServletContext().getRealPath("/uploads/profiles/");
                    Path uploadPath = Paths.get(uploadDir);
                    Files.createDirectories(uploadPath);

                    // Use Files.copy with InputStream for reliable saving
                    Path dest = uploadPath.resolve(fileName);
                    try (InputStream in = filePart.getInputStream()) {
                        Files.copy(in, dest, StandardCopyOption.REPLACE_EXISTING);
                    }

                    us.updateProfileImage(user.getUserId(), "profiles/" + fileName);
                    User fresh = us.findById(user.getUserId());
                    req.getSession().setAttribute("loggedInUser", fresh);
                    req.getSession().setAttribute("flash", "Profile photo updated!");
                    try { activityLog.log(user.getUserId(), "UPDATE_PROFILE_IMAGE", "Updated profile picture", req); } catch (Exception ignored) {}
                }
            } else if ("deleteAccount".equals(action)) {
                String confirmPassword = req.getParameter("confirmPassword");
                User verified = us.authenticate(user.getEmail(), confirmPassword);
                if (verified != null) {
                    us.delete(user.getUserId());
                    try { activityLog.log(user.getUserId(), "DELETE_ACCOUNT", "Account deleted", req); } catch (Exception ignored) {}
                    req.getSession().invalidate();
                    resp.sendRedirect(req.getContextPath() + "/auth");
                    return;
                } else {
                    req.getSession().setAttribute("flash", "Password incorrect. Account not deleted.");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("flash", "An error occurred. Please try again.");
        }

        resp.sendRedirect(req.getContextPath() + "/user/profile");
    }
}
