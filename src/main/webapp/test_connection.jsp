<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="TouristDestination.util.DatabaseConfig" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Connection Test</title>
</head>
<body>
    <h1>Database Connection Test</h1>
    
    <%
    try {
        out.println("<p>Testing database connection...</p>");
        
        // Test DatabaseConfig
        DatabaseConfig dbConfig = DatabaseConfig.getInstance();
        out.println("<p>DatabaseConfig instance created successfully.</p>");
        
        // Test database connection
        Connection conn = dbConfig.getConnection();
        out.println("<p>Database connection established successfully!</p>");
        
        // Test a simple query
        PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) as count FROM tourist.signup");
        ResultSet rs = ps.executeQuery();
        
        if (rs.next()) {
            int count = rs.getInt("count");
            out.println("<p>Current user count in signup table: " + count + "</p>");
        }
        
        rs.close();
        ps.close();
        conn.close();
        
        out.println("<p style='color: green;'>✅ All database tests passed!</p>");
        
    } catch (Exception e) {
        out.println("<p style='color: red;'>❌ Database connection failed:</p>");
        out.println("<pre>" + e.getMessage() + "</pre>");
        e.printStackTrace();
    }
    %>
    
    <hr>
    <h2>Environment Variables</h2>
    <p><strong>DB_URL:</strong> <%= System.getenv("DB_URL") %></p>
    <p><strong>DB_USERNAME:</strong> <%= System.getenv("DB_USERNAME") %></p>
    <p><strong>DB_PASSWORD:</strong> <%= System.getenv("DB_PASSWORD") != null ? "***" : "null" %></p>
    <p><strong>APP_ENV:</strong> <%= System.getenv("APP_ENV") %></p>
</body>
</html>