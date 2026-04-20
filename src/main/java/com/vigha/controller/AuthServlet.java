package com.vigha.controller;

import com.vigha.model.User;
import com.vigha.service.UserService;
import com.vigha.service.ActivityLogService;
import com.vigha.dao.LoginAttemptDAO;
import com.vigha.util.ValidationUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {
    private final UserService userService = new UserService();
    private final ActivityLogService activityLog = new ActivityLogService();
    private final LoginAttemptDAO loginAttemptDAO = new LoginAttemptDAO();

    private static final int MAX_ATTEMPTS = 5;
    private static final int LOCKOUT_MINUTES = 15;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/jsp/onboarding/auth.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("login".equals(action)) {
            String email = ValidationUtil.trim(req.getParameter("email"));
            String password = req.getParameter("password");
            String clientIp = getClientIp(req);

            // Rate limiting check (non-fatal if table missing)
            int failedAttempts = 0;
            try {
                failedAttempts = loginAttemptDAO.countFailedAttempts(clientIp, LOCKOUT_MINUTES);
            } catch (Exception ignored) { }

            if (failedAttempts >= MAX_ATTEMPTS) {
                req.setAttribute("error", "Too many failed attempts. Please try again in " + LOCKOUT_MINUTES + " minutes.");
                req.setAttribute("isLogin", true);
                req.getRequestDispatcher("/WEB-INF/jsp/onboarding/auth.jsp").forward(req, resp);
                return;
            }

            if (!ValidationUtil.isValidEmail(email)) {
                req.setAttribute("error", "Please enter a valid email address");
                req.setAttribute("isLogin", true);
                req.getRequestDispatcher("/WEB-INF/jsp/onboarding/auth.jsp").forward(req, resp);
                return;
            }

            User user = userService.authenticate(email, password);
            if (user != null) {
                if (!"ACTIVE".equals(user.getStatus())) {
                    req.setAttribute("error", "Your account has been suspended. Please contact support.");
                    req.setAttribute("isLogin", true);
                    req.getRequestDispatcher("/WEB-INF/jsp/onboarding/auth.jsp").forward(req, resp);
                    return;
                }
                // Record successful login (non-fatal)
                try { loginAttemptDAO.recordAttempt(clientIp, email, true); } catch (Exception ignored) { }

                HttpSession session = req.getSession();
                session.setAttribute("loggedInUser", user);
                session.setMaxInactiveInterval(30 * 60); // 30 min timeout

                // Remember me functionality
                String rememberMe = req.getParameter("rememberMe");
                if ("on".equals(rememberMe) || "true".equals(rememberMe)) {
                    session.setMaxInactiveInterval(7 * 24 * 60 * 60); // 7 days
                }

                try { userService.updateLastLogin(user.getUserId()); } catch (Exception ignored) { }
                try { activityLog.log(user.getUserId(), "LOGIN", "Logged in successfully", req); } catch (Exception ignored) { }

                if (user.getRoleId() == 3) {
                    resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/user/dashboard");
                }
            } else {
                // Record failed attempt (non-fatal)
                try { loginAttemptDAO.recordAttempt(clientIp, email, false); } catch (Exception ignored) { }
                try { activityLog.log(0, "LOGIN_FAILED", "Failed login attempt for: " + email, req); } catch (Exception ignored) { }

                int remaining = MAX_ATTEMPTS - failedAttempts - 1;
                String errorMsg = "Invalid email or password";
                if (remaining <= 2 && remaining > 0) {
                    errorMsg += ". " + remaining + " attempt(s) remaining before lockout.";
                }

                req.setAttribute("error", errorMsg);
                req.setAttribute("isLogin", true);
                req.getRequestDispatcher("/WEB-INF/jsp/onboarding/auth.jsp").forward(req, resp);
            }
        } else if ("register".equals(action)) {
            String firstName = ValidationUtil.trim(req.getParameter("firstName"));
            String lastName = ValidationUtil.trim(req.getParameter("lastName"));
            String email = ValidationUtil.trim(req.getParameter("email"));
            String password = req.getParameter("password");
            String mobile = ValidationUtil.trim(req.getParameter("mobile"));

            // Server-side validation
            StringBuilder errors = new StringBuilder();
            if (!ValidationUtil.isNotEmpty(firstName)) errors.append("First name is required. ");
            if (!ValidationUtil.isNotEmpty(lastName)) errors.append("Last name is required. ");
            if (!ValidationUtil.isValidEmail(email)) errors.append("Valid email is required. ");
            if (!ValidationUtil.isValidPassword(password)) errors.append("Password must be at least 8 characters with 1 uppercase and 1 digit. ");
            if (!ValidationUtil.isValidMobile(mobile)) errors.append("Mobile must be 10 digits. ");

            if (errors.length() > 0) {
                req.setAttribute("error", errors.toString().trim());
                req.setAttribute("isLogin", false);
                req.getRequestDispatcher("/WEB-INF/jsp/onboarding/auth.jsp").forward(req, resp);
                return;
            }

            User user = new User();
            user.setFirstName(firstName);
            user.setLastName(lastName);
            user.setEmail(email);
            user.setPassword(password);
            user.setMobile(mobile);

            String isBrokerStr = req.getParameter("isBroker");
            boolean isBroker = "on".equals(isBrokerStr) || "true".equals(isBrokerStr);
            user.setBroker(isBroker);
            user.setRoleId(isBroker ? 2 : 1);
            if (isBroker) {
                user.setAgencyName(req.getParameter("agencyName"));
            }

            String lang = (String) req.getSession().getAttribute("preferredLang");
            user.setPreferredLang(lang != null ? lang : "en");

            int userId = userService.register(user);
            if (userId > 0) {
                user.setUserId(userId);
                user.setRoleName(isBroker ? "BROKER" : "USER");
                user.setStatus("ACTIVE");
                req.getSession().setAttribute("loggedInUser", user);
                req.getSession().setAttribute("flash", "Welcome to Vigha! Your account has been created successfully.");
                activityLog.log(userId, "REGISTER", "New user registered: " + email, req);
                resp.sendRedirect(req.getContextPath() + "/user/dashboard");
            } else {
                req.setAttribute("error", "Email already exists or registration failed");
                req.setAttribute("isLogin", false);
                req.getRequestDispatcher("/WEB-INF/jsp/onboarding/auth.jsp").forward(req, resp);
            }
        }
    }

    private String getClientIp(HttpServletRequest req) {
        String ip = req.getHeader("X-Forwarded-For");
        if (ip == null || ip.isEmpty()) ip = req.getRemoteAddr();
        return ip;
    }
}
