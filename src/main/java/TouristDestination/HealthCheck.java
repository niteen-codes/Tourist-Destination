package TouristDestination;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import TouristDestination.util.DatabaseConfig;

/**
 * Health Check Servlet
 * Provides application health status and database connectivity check
 */
@WebServlet("/health")
public class HealthCheck extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DatabaseConfig dbConfig;
    
    @Override
    public void init() throws ServletException {
        super.init();
        try {
            dbConfig = DatabaseConfig.getInstance();
            System.out.println("HealthCheck servlet initialized successfully");
        } catch (Exception e) {
            System.err.println("HealthCheck servlet initialization failed: " + e.getMessage());
            e.printStackTrace();
            throw new ServletException("Failed to initialize HealthCheck servlet", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();
        
        try {
            // Test database connectivity
            boolean dbConnected = testDatabaseConnection();
            
            // Test servlet initialization
            boolean servletInitialized = (dbConfig != null);
            
            // Overall health status
            boolean healthy = dbConnected && servletInitialized;
            
            // Build JSON response
            StringBuilder json = new StringBuilder();
            json.append("{\n");
            json.append("  \"status\": \"").append(healthy ? "healthy" : "unhealthy").append("\",\n");
            json.append("  \"timestamp\": \"").append(new java.util.Date()).append("\",\n");
            json.append("  \"checks\": {\n");
            json.append("    \"database\": ").append(dbConnected).append(",\n");
            json.append("    \"servlet_initialized\": ").append(servletInitialized).append("\n");
            json.append("  },\n");
            json.append("  \"application\": \"Tourist Destination\",\n");
            json.append("  \"version\": \"1.0.0\"\n");
            json.append("}\n");
            
            if (healthy) {
                resp.setStatus(HttpServletResponse.SC_OK);
            } else {
                resp.setStatus(HttpServletResponse.SC_SERVICE_UNAVAILABLE);
            }
            
            out.print(json.toString());
            System.out.println("Health check completed: " + (healthy ? "HEALTHY" : "UNHEALTHY"));
            
        } catch (Exception e) {
            System.err.println("Health check error: " + e.getMessage());
            e.printStackTrace();
            
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\n");
            out.print("  \"status\": \"error\",\n");
            out.print("  \"message\": \"" + e.getMessage() + "\",\n");
            out.print("  \"timestamp\": \"" + new java.util.Date() + "\"\n");
            out.print("}\n");
        } finally {
            out.close();
        }
    }
    
    private boolean testDatabaseConnection() {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            System.out.println("Testing database connection...");
            con = dbConfig.getConnection();
            ps = con.prepareStatement("SELECT 1 as test_value");
            rs = ps.executeQuery();
            
            if (rs.next()) {
                int testValue = rs.getInt("test_value");
                System.out.println("Database connection test successful. Test value: " + testValue);
                return true;
            } else {
                System.err.println("Database connection test failed: No result returned");
                return false;
            }
            
        } catch (SQLException e) {
            System.err.println("Database connection test failed: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                System.err.println("Error closing database resources: " + e.getMessage());
            }
        }
    }

    @Override
    public void destroy() {
        super.destroy();
        System.out.println("HealthCheck servlet destroyed");
    }
}