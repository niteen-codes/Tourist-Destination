package TouristDestination;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import TouristDestination.util.DatabaseConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * SignUp Servlet
 * Handles user registration and account creation
 */
@WebServlet("/signup")
public class SignUp extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = LoggerFactory.getLogger(SignUp.class);
    private DatabaseConfig dbConfig;
    
    @Override
    public void init() throws ServletException {
        super.init();
        dbConfig = DatabaseConfig.getInstance();
        logger.info("SignUp servlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Redirect GET requests to signup page
        resp.sendRedirect(req.getContextPath() + "/CA.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        System.out.println("SignUp doPost: Starting registration process");
        
        String fname = req.getParameter("fname");
        String lname = req.getParameter("lname");
        String mobile = req.getParameter("pno");
        String email = req.getParameter("email");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        
        System.out.println("SignUp doPost: Received parameters - fname: " + fname + ", lname: " + lname + ", mobile: " + mobile + ", email: " + email + ", username: " + username);
        
        // Validate input parameters
        if (fname == null || fname.trim().isEmpty() ||
            lname == null || lname.trim().isEmpty() ||
            mobile == null || mobile.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            
            System.out.println("SignUp doPost: Validation failed - missing required fields");
            logger.warn("SignUp attempt with missing required fields from IP: {}", req.getRemoteAddr());
            req.setAttribute("errorMessage", "All fields are required");
            RequestDispatcher rd = req.getRequestDispatcher("CA.jsp");
            rd.forward(req, resp);
            return;
        }
        
        // Trim input values
        fname = fname.trim();
        lname = lname.trim();
        mobile = mobile.trim();
        email = email.trim();
        username = username.trim();
        
        // Basic email validation
        if (!isValidEmail(email)) {
            System.out.println("SignUp doPost: Invalid email format: " + email);
            logger.warn("SignUp attempt with invalid email '{}' from IP: {}", email, req.getRemoteAddr());
            req.setAttribute("errorMessage", "Please enter a valid email address");
            RequestDispatcher rd = req.getRequestDispatcher("CA.jsp");
            rd.forward(req, resp);
            return;
        }
        
        // Basic mobile validation
        if (!isValidMobile(mobile)) {
            System.out.println("SignUp doPost: Invalid mobile format: " + mobile);
            logger.warn("SignUp attempt with invalid mobile '{}' from IP: {}", mobile, req.getRemoteAddr());
            req.setAttribute("errorMessage", "Please enter a valid mobile number");
            RequestDispatcher rd = req.getRequestDispatcher("CA.jsp");
            rd.forward(req, resp);
            return;
        }
        
        Connection con = null;
        PreparedStatement ps = null;
        
        try {
            System.out.println("SignUp doPost: Attempting database connection");
            con = dbConfig.getConnection();
            System.out.println("SignUp doPost: Database connection successful");
            ps = con.prepareStatement("INSERT INTO tourist.signup (fname, lname, mobile, email, username, password) VALUES (?, ?, ?, ?, ?, ?)");
            ps.setString(1, fname);
            ps.setString(2, lname);
            ps.setString(3, mobile);
            ps.setString(4, email);
            ps.setString(5, username);
            ps.setString(6, password);
            
            System.out.println("SignUp doPost: Executing insert statement");
            int rowsAffected = ps.executeUpdate();
            System.out.println("SignUp doPost: Rows affected: " + rowsAffected);
            
            if (rowsAffected > 0) {
                System.out.println("SignUp doPost: Registration successful for username: " + username);
                logger.info("New user registered successfully: username='{}', email='{}' from IP: {}", 
                           username, email, req.getRemoteAddr());
                
                // Set success message and forward to login page
                req.setAttribute("successMessage", "Registration successful! Please login with your credentials.");
                RequestDispatcher rd = req.getRequestDispatcher("Login.jsp");
                rd.forward(req, resp);
            } else {
                System.out.println("SignUp doPost: No rows affected - registration failed");
                logger.error("Failed to insert user record for username '{}'", username);
                req.setAttribute("errorMessage", "Registration failed. Please try again.");
                RequestDispatcher rd = req.getRequestDispatcher("CA.jsp");
                rd.forward(req, resp);
            }
            
        } catch (SQLException e) {
            System.out.println("SignUp doPost: SQLException occurred: " + e.getMessage());
            System.out.println("SignUp doPost: SQL State: " + e.getSQLState());
            System.out.println("SignUp doPost: Error Code: " + e.getErrorCode());
            logger.error("Database error during user registration for username '{}': {}", username, e.getMessage(), e);
            
            String errorMessage = "Registration failed. Please try again.";
            if (e.getMessage().contains("Duplicate entry")) {
                System.out.println("SignUp doPost: Duplicate entry detected");
                if (e.getMessage().contains("username")) {
                    errorMessage = "Username already exists. Please choose a different username.";
                } else if (e.getMessage().contains("email")) {
                    errorMessage = "Email already registered. Please use a different email address.";
                } else if (e.getMessage().contains("mobile")) {
                    errorMessage = "Mobile number already registered. Please use a different mobile number.";
                }
            }
            
            System.out.println("SignUp doPost: Setting error message: " + errorMessage);
            req.setAttribute("errorMessage", errorMessage);
            RequestDispatcher rd = req.getRequestDispatcher("CA.jsp");
            rd.forward(req, resp);
        } finally {
            // Clean up database resources
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                logger.error("Error closing database resources: {}", e.getMessage());
            }
        }
    }
    
    /**
     * Basic email validation
     */
    private boolean isValidEmail(String email) {
        return email != null && email.matches("^[A-Za-z0-9+_.-]+@(.+)$");
    }
    
    /**
     * Basic mobile number validation
     */
    private boolean isValidMobile(String mobile) {
        return mobile != null && mobile.matches("^[0-9]{10,15}$");
    }

    @Override
    public void destroy() {
        super.destroy();
        logger.info("SignUp servlet destroyed");
    }
}
