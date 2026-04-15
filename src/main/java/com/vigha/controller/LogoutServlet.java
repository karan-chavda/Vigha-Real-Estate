package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.service.ActivityLogService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    private final ActivityLogService activityLog = new ActivityLogService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("loggedInUser");
            if (user != null) {
                activityLog.log(user.getUserId(), "LOGOUT", "User logged out", req);
            }
            session.invalidate();
        }
        resp.sendRedirect(req.getContextPath() + "/auth");
    }
}
