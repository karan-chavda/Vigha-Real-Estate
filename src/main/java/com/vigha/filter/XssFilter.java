package com.vigha.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Set;

/**
 * XSS Prevention filter - sanitizes request parameters to prevent cross-site scripting.
 * Only sanitizes output-bound parameters; does NOT sanitize headers or internal tokens.
 */
public class XssFilter implements Filter {

    // Parameters that should NOT be sanitized (security tokens, dates, etc.)
    private static final Set<String> SKIP_PARAMS = Set.of("_csrf", "visitDate", "password",
            "newPassword", "confirmPassword", "currentPassword", "deletePassword");

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        chain.doFilter(new XssRequestWrapper((HttpServletRequest) req), res);
    }

    /**
     * Wrapper that sanitizes parameter values but preserves headers and internal tokens.
     */
    private static class XssRequestWrapper extends HttpServletRequestWrapper {
        public XssRequestWrapper(HttpServletRequest request) {
            super(request);
        }

        @Override
        public String getParameter(String name) {
            String value = super.getParameter(name);
            if (value == null || SKIP_PARAMS.contains(name)) return value;
            return sanitize(value);
        }

        @Override
        public String[] getParameterValues(String name) {
            String[] values = super.getParameterValues(name);
            if (values == null || SKIP_PARAMS.contains(name)) return values;
            String[] sanitized = new String[values.length];
            for (int i = 0; i < values.length; i++) {
                sanitized[i] = sanitize(values[i]);
            }
            return sanitized;
        }

        // DO NOT override getHeader() — sanitizing headers breaks Content-Type,
        // X-Requested-With, and other internal headers needed by filters and servlets.

        private String sanitize(String value) {
            if (value == null) return null;
            // Escape HTML special characters but NOT forward slash
            // (slashes are common in dates, paths, and non-dangerous contexts)
            return value
                    .replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#x27;");
        }
    }
}
