<%@ page import="java.sql.*" %>
<%!
    // Database connection utility method for JSP pages
    public Connection getDbConnection() throws ClassNotFoundException, SQLException {
        // Load MySQL driver
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        // First, check for environment variables (Docker/Production)
        String dbUrl = System.getenv("DB_URL");
        String dbUsername = System.getenv("DB_USERNAME");
        String dbPassword = System.getenv("DB_PASSWORD");
        
        if (dbUrl != null && dbUsername != null && dbPassword != null) {
            // Use environment variables (Docker/Production)
            return DriverManager.getConnection(dbUrl, dbUsername, dbPassword);
        } else {
            // Fallback to local development settings
            String localUrl = "jdbc:mysql://localhost:3306/tourist?useSSL=false&serverTimezone=UTC&autoReconnect=true&useUnicode=true&characterEncoding=UTF-8&allowPublicKeyRetrieval=true";
            return DriverManager.getConnection(localUrl, "root", "root");
        }
    }
%>