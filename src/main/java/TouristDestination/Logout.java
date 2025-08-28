package TouristDestination;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Logout Servlet
 * Handles user and admin logout operations with proper session management
 */
@WebServlet("/logout")
public class Logout extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = LoggerFactory.getLogger(Logout.class);
    
    @Override
    public void init() throws ServletException {
        super.init();
        logger.info("Logout servlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        handleLogout(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        handleLogout(req, resp);
    }
    
    /**
     * Handle logout for both GET and POST requests
     */
    private void handleLogout(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        String userType = "guest";
        String username = "anonymous";
        
        if (session != null) {
            // Get user information before session invalidation
            String sessionUsername = (String) session.getAttribute("username");
            String adminUsername = (String) session.getAttribute("adminUsername");
            String sessionUserType = (String) session.getAttribute("userType");
            
            if (sessionUsername != null) {
                username = sessionUsername;
                userType = sessionUserType != null ? sessionUserType : "user";
            } else if (adminUsername != null) {
                username = adminUsername;
                userType = "admin";
            }
            
            try {
                // Invalidate the session
                session.invalidate();
                logger.info("Session invalidated successfully for {} user '{}' from IP: {}", 
                    userType, username, req.getRemoteAddr());
            } catch (IllegalStateException e) {
                logger.warn("Session was already invalidated for user '{}': {}", username, e.getMessage());
            }
        } else {
            logger.info("No active session found for logout request from IP: {}", req.getRemoteAddr());
        }
        
        // Clear any session-related cookies
        clearSessionCookies(resp);
        
        // Redirect based on user type
        String redirectUrl = determineRedirectUrl(userType);
        
        // Add logout success parameter
        if (redirectUrl.contains("?")) {
            redirectUrl += "&logout=success";
        } else {
            redirectUrl += "?logout=success";
        }
        
        logger.info("Redirecting {} user '{}' to: {}", userType, username, redirectUrl);
        resp.sendRedirect(req.getContextPath() + "/" + redirectUrl);
    }
    
    /**
     * Clear session-related cookies
     */
    private void clearSessionCookies(HttpServletResponse resp) {
        try {
            // Clear JSESSIONID cookie
            jakarta.servlet.http.Cookie sessionCookie = new jakarta.servlet.http.Cookie("JSESSIONID", "");
            sessionCookie.setMaxAge(0);
            sessionCookie.setPath("/");
            resp.addCookie(sessionCookie);
            
            // Clear any custom session cookies if they exist
            jakarta.servlet.http.Cookie userCookie = new jakarta.servlet.http.Cookie("user", "");
            userCookie.setMaxAge(0);
            userCookie.setPath("/");
            resp.addCookie(userCookie);
            
            logger.debug("Session cookies cleared successfully");
        } catch (Exception e) {
            logger.warn("Error clearing session cookies: {}", e.getMessage());
        }
    }
    
    /**
     * Determine redirect URL based on user type
     */
    private String determineRedirectUrl(String userType) {
        switch (userType) {
            case "admin":
                return "AdminLogin.jsp";
            case "user":
            default:
                return "HomePage.jsp";
        }
    }
    
    @Override
    public void destroy() {
        super.destroy();
        logger.info("Logout servlet destroyed");
    }
}