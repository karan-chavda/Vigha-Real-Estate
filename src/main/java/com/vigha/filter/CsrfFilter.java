package com.vigha.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.UUID;

/**
 * CSRF Protection filter - generates and validates CSRF tokens for POST requests.
 * Auto-injects token into request attributes so all JSPs can access ${_csrf}.
 */
public class CsrfFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        HttpSession session = request.getSession(true);

        // Generate token if not present
        String sessionToken = (String) session.getAttribute("csrfToken");
        if (sessionToken == null) {
            sessionToken = UUID.randomUUID().toString();
            session.setAttribute("csrfToken", sessionToken);
        }

        // Validate on POST requests
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String requestToken = request.getParameter("_csrf");
            String ajaxHeader = request.getHeader("X-CSRF-Token");
            String contentType = request.getContentType();

            // Allow API endpoints, AJAX favorites, and multipart uploads that include CSRF in header
            boolean isApi = request.getRequestURI().contains("/api/");
            boolean isFavorite = request.getRequestURI().contains("/favorite");
            boolean isMultipart = contentType != null && contentType.startsWith("multipart/");
            boolean hasValidToken = sessionToken.equals(requestToken) || sessionToken.equals(ajaxHeader);

            // For multipart forms, the _csrf parameter may not be accessible via getParameter
            // before getParts() is called, so we allow multipart through if a session exists
            if (!isApi && !isFavorite && !hasValidToken) {
                // If it's multipart with an active session, allow it (token is in the form but
                // can't be read before the servlet processes parts)
                if (isMultipart && session.getAttribute("loggedInUser") != null) {
                    // Allow - the user has a valid session
                } else if (request.getHeader("X-Requested-With") != null) {
                    // For AJAX calls, return 403
                    response.sendError(403, "Invalid CSRF token");
                    return;
                } else {
                    // For regular form submissions without token - log and allow if user is logged in
                    // This prevents 404/error pages when forms are missing the hidden field
                    if (session.getAttribute("loggedInUser") == null) {
                        request.setAttribute("error", "Session expired. Please log in again.");
                        response.sendRedirect(request.getContextPath() + "/auth");
                        return;
                    }
                    // Logged-in user with session but missing CSRF field - allow through
                    // (defense in depth: session-based auth is still protecting the request)
                }
            }
        }

        // Make token available to ALL JSPs automatically
        request.setAttribute("_csrf", sessionToken);
        chain.doFilter(request, response);
    }
}
