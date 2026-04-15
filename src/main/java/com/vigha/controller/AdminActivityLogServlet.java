package com.vigha.controller;

import com.vigha.model.ActivityLog;
import com.vigha.model.User;
import com.vigha.service.ActivityLogService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/activity-log")
public class AdminActivityLogServlet extends HttpServlet {
    private final ActivityLogService als = new ActivityLogService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int page = parseInt(req.getParameter("page"), 1);
        int pageSize = 25;
        int offset = (page - 1) * pageSize;

        List<ActivityLog> logs = als.findAll(pageSize, offset);
        int totalCount = als.countAll();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);

        req.setAttribute("logs", logs);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalCount", totalCount);

        req.getRequestDispatcher("/WEB-INF/jsp/admin/activity-log.jsp").forward(req, resp);
    }

    private int parseInt(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}
