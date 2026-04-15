package com.vigha.controller;

import com.vigha.dao.LocationDAO;
import com.vigha.model.User;
import com.vigha.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/users")
public class AdminManageUsersServlet extends HttpServlet {
    private final UserService us = new UserService();
    private final LocationDAO locationDAO = new LocationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("edit".equals(action)) {
            int id = parseInt(req.getParameter("id"));
            User u = us.findById(id);
            req.setAttribute("editUser", u);
            req.setAttribute("roles", locationDAO.getRoles());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/user-form.jsp").forward(req, resp);
        } else if ("add".equals(action)) {
            req.setAttribute("roles", locationDAO.getRoles());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/user-form.jsp").forward(req, resp);
        } else if ("delete".equals(action)) {
            int id = parseInt(req.getParameter("id"));
            us.delete(id);
            resp.sendRedirect(req.getContextPath() + "/admin/users");
        } else {
            req.setAttribute("users", us.findAll());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/manage-users.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            User u = new User();
            u.setFirstName(req.getParameter("firstName"));
            u.setLastName(req.getParameter("lastName"));
            u.setEmail(req.getParameter("email"));
            u.setMobile(req.getParameter("mobile"));
            u.setPassword(req.getParameter("password"));
            u.setRoleId(parseInt(req.getParameter("roleId")));
            u.setStatus("ACTIVE");
            us.register(u);
        } else if ("update".equals(action)) {
            User u = new User();
            u.setUserId(parseInt(req.getParameter("userId")));
            u.setFirstName(req.getParameter("firstName"));
            u.setLastName(req.getParameter("lastName"));
            u.setEmail(req.getParameter("email"));
            u.setMobile(req.getParameter("mobile"));
            u.setRoleId(parseInt(req.getParameter("roleId")));
            u.setStatus(req.getParameter("status"));
            us.update(u);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/users");
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
}
