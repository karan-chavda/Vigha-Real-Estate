package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.service.UserService;
import com.vigha.service.PropertyService;
import com.vigha.service.ActivityLogService;
import com.vigha.service.NotificationService;
import com.vigha.dao.ChatDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;

@WebServlet("/user/profile")
@MultipartConfig(maxFileSize = 5242880) // 5MB
public class ProfileServlet extends HttpServlet {
    private final UserService us = new UserService();
    private final PropertyService ps = new PropertyService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final NotificationService notifService = new NotificationService();
    private final ChatDAO chatDAO = new ChatDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        User fresh = us.findById(user.getUserId());
        if (fresh != null) req.getSession().setAttribute("loggedInUser", fresh);
        req.setAttribute("propertyCount", ps.countByUser(user.getUserId()));
        req.setAttribute("unreadNotifs", notifService.getUnreadCount(user.getUserId()));
        req.setAttribute("unreadMessages", chatDAO.getTotalUnreadCount(user.getUserId()));
        req.getRequestDispatcher("/WEB-INF/jsp/user/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String action = req.getParameter("action");

        if ("updateProfile".equals(action)) {
            user.setFirstName(req.getParameter("firstName"));
            user.setLastName(req.getParameter("lastName"));
            user.setMobile(req.getParameter("mobile"));
            us.update(user);
            User fresh = us.findById(user.getUserId());
            req.getSession().setAttribute("loggedInUser", fresh);
            activityLog.log(user.getUserId(), "UPDATE_PROFILE", "Updated profile information", req);
        } else if ("changePassword".equals(action)) {
            String newPassword = req.getParameter("newPassword");
            if (newPassword != null && newPassword.length() >= 6) {
                us.updatePassword(user.getUserId(), newPassword);
                activityLog.log(user.getUserId(), "CHANGE_PASSWORD", "Changed password", req);
            }
        } else if ("uploadImage".equals(action)) {
            Part filePart = req.getPart("profileImage");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = System.currentTimeMillis() + "_" + Paths.get(filePart.getSubmittedFileName()).getFileName();
                String uploadDir = getServletContext().getRealPath("/uploads/profiles/");
                Files.createDirectories(Paths.get(uploadDir));
                filePart.write(uploadDir + fileName);
                us.updateProfileImage(user.getUserId(), "profiles/" + fileName);
                User fresh = us.findById(user.getUserId());
                req.getSession().setAttribute("loggedInUser", fresh);
                activityLog.log(user.getUserId(), "UPDATE_PROFILE_IMAGE", "Updated profile picture", req);
            }
        }

        resp.sendRedirect(req.getContextPath() + "/user/profile");
    }
}
