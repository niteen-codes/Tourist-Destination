<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ include file="WEB-INF/includes/dbConnection.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Database Test</title>
</head>
<body>
    <h2>Database Connection Test</h2>
    
    <%
    try {
        out.println("<p>Testing database connection...</p>");
        Connection con = getDbConnection();
        out.println("<p>Database connection successful!</p>");
        
        PreparedStatement pstmt = con.prepareStatement("SELECT bookingid, firstname, lastname FROM tourist.booking WHERE bookingid = 44457");
        ResultSet rs = pstmt.executeQuery();
        
        if (rs.next()) {
            out.println("<p>Found booking record:</p>");
            out.println("<ul>");
            out.println("<li>Booking ID: " + rs.getString("bookingid") + "</li>");
            out.println("<li>First Name: " + rs.getString("firstname") + "</li>");
            out.println("<li>Last Name: " + rs.getString("lastname") + "</li>");
            out.println("</ul>");
        } else {
            out.println("<p>No booking found with ID 44457</p>");
        }
        
        con.close();
        out.println("<p>Test completed successfully!</p>");
        
    } catch (Exception e) {
        out.println("<p>Error: " + e.getClass().getSimpleName() + "</p>");
        out.println("<p>Message: " + e.getMessage() + "</p>");
        out.println("<pre>");
        e.printStackTrace(new java.io.PrintWriter(out));
        out.println("</pre>");
    }
    %>
    
</body>
</html>