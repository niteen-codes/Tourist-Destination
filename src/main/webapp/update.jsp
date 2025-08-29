<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ include file="WEB-INF/includes/dbConnection.jsp" %>

<%@ page import="java.io.IOException,
                    java.sql.Connection,
                    java.sql.DriverManager,
                    java.sql.PreparedStatement,
                    TouristDestination.util.EmailConfig" %>

<%

String recipientEmail = request.getParameter("email");
     int bookingid=Integer.parseInt(request.getParameter("bookingid"));
     String fname=request.getParameter("firstName");
     String lname=request.getParameter("lastName");
     String doj=request.getParameter("dob");
     String gender=request.getParameter("gender");
     String mobile=request.getParameter("mobile");
     String email=request.getParameter("email");
     String address=request.getParameter("address");
     String srcCountry=request.getParameter("country");
     String srcState=request.getParameter("state");
     String srcCity=request.getParameter("city");
     String destination=request.getParameter("destination");
     String transport=request.getParameter("transportationType");
     String accomodation=request.getParameter("accommodationType");
     

    try {
        Connection con = getDbConnection();
        // Updated query to properly handle destination columns
        PreparedStatement pstmt = con.prepareStatement("UPDATE tourist.booking SET firstname=?, lastname=?, DOJ=?, gender=?, mobile=?, email=?, address=?, country=?, state=?, city=?, dcountry=?, dstate=?, dcity=?, transport=?, accomodation=? WHERE bookingid=?");
        pstmt.setString(1, fname);
        pstmt.setString(2, lname);
        pstmt.setString(3, doj);
        pstmt.setString(4, gender);
        pstmt.setString(5, mobile);
        pstmt.setString(6, email);
        pstmt.setString(7, address);
        pstmt.setString(8, srcCountry);
        pstmt.setString(9, srcState);
        pstmt.setString(10, srcCity);
        // Handle destination - use destination as dcity and set default values for dcountry and dstate
        String destCountry = "India"; // Default destination country
        String destState = "Maharashtra"; // Default destination state  
        pstmt.setString(11, destCountry);
        pstmt.setString(12, destState);
        pstmt.setString(13, destination); // destination goes to dcity
        pstmt.setString(14, transport);
        pstmt.setString(15, accomodation);
        pstmt.setInt(16, bookingid);
       
        int rowsUpdated = pstmt.executeUpdate();
        con.close();
        
        // Send email notification for booking update using EmailConfig utility
        try {
            // Import EmailConfig at the top of the file
            TouristDestination.util.EmailConfig.sendBookingUpdate(
                recipientEmail, 
                (long)bookingid, 
                fname, 
                lname, 
                doj, 
                destination, 
                transport, 
                accomodation
            );
            System.out.println("Booking update email sent successfully to: " + recipientEmail);
        } catch (Exception emailError) {
            System.err.println("Email notification failed for booking update. ID: " + bookingid + ". Error: " + emailError.getMessage());
        }
        
        response.sendRedirect("index.jsp?success=true");
    } catch (Exception e) {
        e.printStackTrace();
        System.err.println("Update error: " + e.getMessage());
        
        // Output error details to response for debugging
        response.setContentType("text/html");
        out.println("<html><body>");
        out.println("<h2>Update Error Details</h2>");
        out.println("<p><strong>Error:</strong> " + e.getClass().getSimpleName() + "</p>");
        out.println("<p><strong>Message:</strong> " + e.getMessage() + "</p>");
        out.println("<p><strong>Stack Trace:</strong></p>");
        out.println("<pre>");
        e.printStackTrace(new java.io.PrintWriter(out));
        out.println("</pre>");
        out.println("<a href='edit.jsp?bookingid=" + request.getParameter("bookingid") + "'>Back to Edit</a>");
        out.println("</body></html>");
        
        // Don't redirect on error, show the error details instead
        // response.sendRedirect("index.jsp?error=true");
    }
    
%>


