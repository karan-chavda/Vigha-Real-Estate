package com.vigha.controller;

import com.vigha.model.Property;
import com.vigha.model.User;
import com.vigha.dao.PropertyDAO;
import com.vigha.dao.SearchDAO;
import com.vigha.service.PropertyService;
import com.vigha.service.ActivityLogService;
import com.vigha.service.DocumentService;
import com.vigha.dao.FavoritesDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Collections;
import java.util.List;

@WebServlet("/user/browse/*")
public class BrowsePropertiesServlet extends HttpServlet {
    private final SearchDAO searchDAO = new SearchDAO();
    private final PropertyDAO dao = new PropertyDAO();
    private final PropertyService propertyService = new PropertyService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final DocumentService documentService = new DocumentService();
    private final FavoritesDAO favDAO = new FavoritesDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User user = (User) req.getSession().getAttribute("loggedInUser");
        if (user == null) { resp.sendRedirect(req.getContextPath() + "/auth"); return; }
        String path = req.getPathInfo();

        if (path != null && path.startsWith("/view")) {
            // View single property
            int propertyId = parseInt(req.getParameter("id"));
            if (propertyId > 0) {
                try {
                    Property prop = propertyService.findById(propertyId);
                    if (prop != null) {
                        // Non-fatal logging
                        try { searchDAO.incrementViewCount(propertyId); } catch (Exception ignored) {}
                        try { dao.recordRecentlyViewed(user.getUserId(), propertyId); } catch (Exception ignored) {}
                        try { activityLog.log(user.getUserId(), "VIEW_PROPERTY", "property", propertyId,
                                "Viewed property: " + prop.getPropertyName(), req); } catch (Exception ignored) {}

                        // Load all images
                        List<String> images = Collections.emptyList();
                        try { images = propertyService.getImages(propertyId); } catch (Exception ignored) {}
                        req.setAttribute("propertyImages", images);

                        boolean isFav = false;
                        try { isFav = favDAO.isFavorited(user.getUserId(), propertyId); } catch (Exception ignored) {}
                        req.setAttribute("isFavorited", isFav);

                        req.setAttribute("property", prop);

                        try { req.setAttribute("documents", documentService.findByProperty(propertyId, user.getUserId())); }
                        catch (Exception e) { req.setAttribute("documents", Collections.emptyList()); }

                        req.getRequestDispatcher("/WEB-INF/jsp/user/property-detail.jsp").forward(req, resp);
                        return;
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
            resp.sendRedirect(req.getContextPath() + "/user/browse");
        } else {
            // Browse listings
            try {
                int page = parseInt(req.getParameter("page"), 1);
                int pageSize = 12;
                int offset = (page - 1) * pageSize;

                List<Property> properties = searchDAO.browse(pageSize, offset);
                int totalCount = searchDAO.countActive();
                int totalPages = (int) Math.ceil((double) totalCount / pageSize);

                // Load user's favorite IDs for heart state
                try { req.setAttribute("favoriteIds", favDAO.getUserFavoriteIds(user.getUserId())); }
                catch (Exception e) { req.setAttribute("favoriteIds", Collections.emptySet()); }

                req.setAttribute("properties", properties);
                req.setAttribute("currentPage", page);
                req.setAttribute("totalPages", totalPages);
                req.setAttribute("totalCount", totalCount);
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("properties", Collections.emptyList());
                req.setAttribute("currentPage", 1);
                req.setAttribute("totalPages", 1);
                req.setAttribute("totalCount", 0);
                req.setAttribute("favoriteIds", Collections.emptySet());
            }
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
