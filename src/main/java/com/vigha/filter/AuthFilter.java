package com.vigha.filter;

import com.vigha.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthFilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedInUser") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/auth");
            return;
        }

        String uri = request.getRequestURI();
        // Admin pages require ADMIN role (roleId = 3)
        if (uri.contains("/admin/") && user.getRoleId() != 3) {
            response.sendRedirect(request.getContextPath() + "/user/dashboard");
            return;
        }

        chain.doFilter(request, response);
    }
}
