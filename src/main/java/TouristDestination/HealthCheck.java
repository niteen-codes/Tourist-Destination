package TouristDestination;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import TouristDestination.util.DatabaseConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Health Check Servlet
 * Provides endpoint to verify application and database connectivity
 */
@WebServlet("/health")
public class HealthCheck extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = LoggerFactory.getLogger(HealthCheck.class);
    private DatabaseConfig dbConfig;
    
    @Override
    public void init() throws ServletException {
        super.init();
        dbConfig = DatabaseConfig.getInstance();
        logger.info("HealthCheck servlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        
        PrintWriter out = resp.getWriter();
        
        try {
            // Check database connectivity
            boolean dbHealthy = checkDatabaseConnectivity();
            
            if (dbHealthy) {
                resp.setStatus(HttpServletResponse.SC_OK);
                out.print("{\"status\": \"healthy\", \"database\": \"connected\"}");
                logger.info("Health check passed - application is healthy");
            } else {
                resp.setStatus(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
                out.print("{\"status\": \"unhealthy\", \"database\": \"disconnected\"}");
                logger.warn("Health check failed - database connection issue");
            }
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
            out.print("{\"status\": \"unhealthy\", \"error\": \"" + e.getMessage() + "\"}");
            logger.error("Health check failed with exception: {}", e.getMessage(), e);
        } finally {
            out.flush();
        }
    }
    
    /**
     * Check database connectivity
     */
    private boolean checkDatabaseConnectivity() {
        try (Connection connection = dbConfig.getConnection()) {
            return connection != null && !connection.isClosed();
        } catch (SQLException e) {
            logger.error("Database connectivity check failed: {}", e.getMessage());
            return false;
        }
    }
}