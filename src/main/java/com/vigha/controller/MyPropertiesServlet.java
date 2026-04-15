package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.service.PropertyService;
import com.vigha.service.BuyRequirementService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/user/my-properties")
public class MyPropertiesServlet extends HttpServlet {
    private final PropertyService ps = new PropertyService();
    private final BuyRequirementService bs = new BuyRequirementService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        req.setAttribute("sellProperties", ps.findByUser(user.getUserId()));
        req.setAttribute("buyRequirements", bs.findByUser(user.getUserId()));
        req.setAttribute("forSaleCount", ps.countByUser(user.getUserId()));
        req.setAttribute("lookingForCount", bs.countByUser(user.getUserId()));
        req.getRequestDispatcher("/WEB-INF/jsp/user/my-properties.jsp").forward(req, resp);
    }
}
