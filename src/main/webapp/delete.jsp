<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<%@ include file="WEB-INF/includes/dbConnection.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
    String bookingid = request.getParameter("bookingid");

    try {
        Connection con = getDbConnection();
        PreparedStatement pstmt = con.prepareStatement("DELETE FROM tourist.booking WHERE bookingid=?");
        pstmt.setString(1, bookingid);
        pstmt.executeUpdate();
        con.close();
        response.sendRedirect("index.jsp");
    } catch (Exception e) {
        out.println(e);
    }
%>
</body>
</html>