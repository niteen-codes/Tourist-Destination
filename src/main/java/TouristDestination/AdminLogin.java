package TouristDestination;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import TouristDestination.util.DatabaseConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * AdminLogin Servlet
 * Handles administrator authentication and session management
 */
@WebServlet("/admin")
public class AdminLogin extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = LoggerFactory.getLogger(AdminLogin.class);
    private DatabaseConfig dbConfig;
    
    @Override
    public void init() throws ServletException {
        super.init();
        dbConfig = DatabaseConfig.getInstance();
        logger.info("AdminLogin servlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Redirect GET requests to admin login page
        resp.sendRedirect(req.getContextPath() + "/AdminLogin.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        
        // Validate input parameters
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            logger.warn("Admin login attempt with missing credentials from IP: {}", req.getRemoteAddr());
            req.setAttribute("errorMessage", "Username and password are required");
            RequestDispatcher rd = req.getRequestDispatcher("AdminLogin.jsp");
            rd.forward(req, resp);
            return;
        }
        
        username = username.trim();
        
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            con = dbConfig.getConnection();
            ps = con.prepareStatement("SELECT username, password FROM tourist.adminn WHERE username = ? AND password = ?");
            ps.setString(1, username);
            ps.setString(2, password);
            
            rs = ps.executeQuery();
            
            if (rs.next()) {
                // Successful authentication
                HttpSession session = req.getSession();
                session.setAttribute("adminUsername", username);
                session.setAttribute("userType", "admin");
                session.setMaxInactiveInterval(1800); // 30 minutes
                
                logger.info("Admin user '{}' logged in successfully from IP: {}", username, req.getRemoteAddr());
                
                // Redirect to admin dashboard
                resp.sendRedirect(req.getContextPath() + "/admin_dashboard.jsp");
            } else {
                // Authentication failed
                logger.warn("Failed admin login attempt for username '{}' from IP: {}", username, req.getRemoteAddr());
                req.setAttribute("errorMessage", "Invalid username or password");
                RequestDispatcher rd = req.getRequestDispatcher("AdminLogin.jsp");
                rd.forward(req, resp);
            }
            
        } catch (SQLException e) {
            logger.error("Database error during admin authentication for username '{}': {}", username, e.getMessage(), e);
            req.setAttribute("errorMessage", "System error. Please try again later.");
            RequestDispatcher rd = req.getRequestDispatcher("AdminLogin.jsp");
            rd.forward(req, resp);
        } finally {
            // Clean up database resources
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                logger.error("Error closing database resources: {}", e.getMessage());
            }
        }
    }

    @Override
    public void destroy() {
        super.destroy();
        logger.info("AdminLogin servlet destroyed");
    }
}
