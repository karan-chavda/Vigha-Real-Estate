package com.vigha.controller;

import com.vigha.model.Property;
import com.vigha.model.User;
import com.vigha.dao.SearchDAO;
import com.vigha.service.PropertyService;
import com.vigha.service.ActivityLogService;
import com.vigha.service.DocumentService;
import com.vigha.dao.FavoritesDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/user/browse/*")
public class BrowsePropertiesServlet extends HttpServlet {
    private final SearchDAO searchDAO = new SearchDAO();
    private final PropertyService propertyService = new PropertyService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final DocumentService documentService = new DocumentService();
    private final FavoritesDAO favDAO = new FavoritesDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        String path = req.getPathInfo();

        if (path != null && path.startsWith("/view")) {
            // View single property
            int propertyId = parseInt(req.getParameter("id"));
            if (propertyId > 0) {
                Property prop = propertyService.findById(propertyId);
                if (prop != null) {
                    searchDAO.incrementViewCount(propertyId);
                    activityLog.log(user.getUserId(), "VIEW_PROPERTY", "property", propertyId, "Viewed property: " + prop.getPropertyName(), req);

                    // Load all images
                    List<String> images = propertyService.getImages(propertyId);
                    req.setAttribute("propertyImages", images);
                    req.setAttribute("isFavorited", favDAO.isFavorited(user.getUserId(), propertyId));
                    req.setAttribute("property", prop);
                    req.setAttribute("documents", documentService.findByProperty(propertyId, user.getUserId()));
                    req.getRequestDispatcher("/WEB-INF/jsp/user/property-detail.jsp").forward(req, resp);
                    return;
                }
            }
            resp.sendRedirect(req.getContextPath() + "/user/browse");
        } else {
            // Browse listings
            int page = parseInt(req.getParameter("page"), 1);
            int pageSize = 12;
            int offset = (page - 1) * pageSize;

            List<Property> properties = searchDAO.browse(pageSize, offset);
            int totalCount = searchDAO.countActive();
            int totalPages = (int) Math.ceil((double) totalCount / pageSize);

            req.setAttribute("properties", properties);
            req.setAttribute("currentPage", page);
            req.setAttribute("totalPages", totalPages);
            req.setAttribute("totalCount", totalCount);
            req.getRequestDispatcher("/WEB-INF/jsp/user/browse.jsp").forward(req, resp);
        }
    }

    private int parseInt(String s) {
        try { return Integer.parseInt(s); } catch (Exception e) { return 0; }
    }
    private int parseInt(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}
