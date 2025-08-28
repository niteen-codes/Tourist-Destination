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
 * Login Servlet
 * Handles user authentication and session management
 */
@WebServlet("/login")
public class Login extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = LoggerFactory.getLogger(Login.class);
    private DatabaseConfig dbConfig;
    
    @Override
    public void init() throws ServletException {
        super.init();
        try {
            dbConfig = DatabaseConfig.getInstance();
            logger.info("Login servlet initialized");
            System.out.println("Login servlet initialized successfully");
        } catch (Exception e) {
            System.err.println("Login servlet initialization failed: " + e.getMessage());
            e.printStackTrace();
            throw new ServletException("Failed to initialize Login servlet", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Redirect GET requests to login page
        resp.sendRedirect(req.getContextPath() + "/Login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        
        // Validate input parameters
        if (username == null || username.trim().isEmpty() || 
            password == null || password.trim().isEmpty()) {
            logger.warn("Login attempt with missing credentials from IP: {}", req.getRemoteAddr());
            req.setAttribute("errorMessage", "Username and password are required");
            RequestDispatcher rd = req.getRequestDispatcher("Login.jsp");
            rd.forward(req, resp);
            return;
        }
        
        username = username.trim();
        
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            con = dbConfig.getConnection();
            ps = con.prepareStatement("SELECT username, fname, lname FROM tourist.signup WHERE username = ? AND password = ?");
            ps.setString(1, username);
            ps.setString(2, password);
            
            rs = ps.executeQuery();
            
            if (rs.next()) {
                // Successful authentication
                String firstName = rs.getString("fname");
                String lastName = rs.getString("lname");
                
                HttpSession session = req.getSession();
                session.setAttribute("username", username);
                session.setAttribute("firstName", firstName);
                session.setAttribute("lastName", lastName);
                session.setAttribute("userType", "user");
                session.setMaxInactiveInterval(3600); // 1 hour
                
                logger.info("User '{}' logged in successfully from IP: {}", username, req.getRemoteAddr());
                
                // Set attributes for the request
                req.setAttribute("username", username);
                req.setAttribute("firstName", firstName);
                req.setAttribute("lastName", lastName);
                
                // Forward to home page
                RequestDispatcher rd = req.getRequestDispatcher("HomePage.jsp");
                rd.forward(req, resp);
            } else {
                // Authentication failed
                logger.warn("Failed login attempt for username '{}' from IP: {}", username, req.getRemoteAddr());
                req.setAttribute("errorMessage", "Invalid username or password");
                RequestDispatcher rd = req.getRequestDispatcher("Login.jsp");
                rd.forward(req, resp);
            }
            
        } catch (SQLException e) {
            logger.error("Database error during authentication for username '{}': {}", username, e.getMessage(), e);
            System.err.println("Database error during authentication for username '" + username + "': " + e.getMessage());
            e.printStackTrace();
            req.setAttribute("errorMessage", "System error. Please try again later.");
            RequestDispatcher rd = req.getRequestDispatcher("Login.jsp");
            rd.forward(req, resp);
        } catch (Exception e) {
            System.err.println("Unexpected error in Login servlet: " + e.getMessage());
            e.printStackTrace();
            req.setAttribute("errorMessage", "System error. Please try again later.");
            RequestDispatcher rd = req.getRequestDispatcher("Login.jsp");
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
        logger.info("Login servlet destroyed");
    }
}
