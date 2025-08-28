<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ include file="WEB-INF/includes/dbConnection.jsp" %>

<%@ page import="java.io.IOException,
                    java.sql.Connection,
                    java.sql.DriverManager,
                    java.sql.PreparedStatement,
                    java.util.Properties,
                    jakarta.mail.Message,
                    jakarta.mail.MessagingException,
                    jakarta.mail.PasswordAuthentication,
                    jakarta.mail.Session,
                    jakarta.mail.Transport,
                    jakarta.mail.internet.InternetAddress,
                    jakarta.mail.internet.MimeMessage,
                    jakarta.servlet.ServletException,
                    jakarta.servlet.annotation.WebServlet,
                    jakarta.servlet.http.HttpServlet,
                    jakarta.servlet.http.HttpServletRequest,
                    jakarta.servlet.http.HttpServletResponse" %>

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
        
        // Skip email notification for now to test basic functionality
        // sendEmailNotification(recipientEmail,(long)bookingid, fname, lname, doj, gender, mobile, email, address, srcCountry,srcState,srcCity, destination, transport, accomodation);
        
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

<%!
private void sendEmailNotification(String recipientEmail,long bookingid, String fname, String lname, String dob, String gender, String mobile, String email, String address, String srcCountry, String srcState,String srcCity, String destination, String transport, String accommodation) throws MessagingException {
    String host = "smtp.gmail.com";
    String username = "touristdestiantion@gmail.com"; 
    String password = "mrkx urft clgv diwu"; 
    
    String body = "<html><head><style>"
            + "body {font-family: Arial, sans-serif; background-color: #f2f2f2;}"
            + ".card {background-color: #f0f8ff; border: 2px solid #ccc; border-radius: 10px; padding: 20px; width: 400px; margin: 0 auto;}"
            + ".header {text-align: center; font-size: 24px; font-weight: bold; margin-bottom: 20px; color: #333;}"
            + ".detail {font-size: 16px; margin-bottom: 10px; color: #555;}"
            + ".footer {font-size: 14px; text-align: center; margin-top: 20px; color: #777;}"
            + ".icon {margin-right: 5px;}"
            + "</style>"
            + "</head><body>";

body += "<div class='card'>";
body += "<div class='header'>Booking Updation Confirmation</div>";
body += "<p class='detail'><b>Booking ID:</b> " + bookingid + "</p>";
body += "<p class='detail'><b>Name:</b> " + fname + " " + lname + "</p>";
body += "<p class='detail'><b>Date of Journey:</b> " + dob + "</p>";
body += "<p class='detail'><b>Gender:</b> " + gender + "</p>";
body += "<p class='detail'><b>Mobile Number:</b> " + mobile + "</p>";
body += "<p class='detail'><b>Email:</b> " + email + "</p>";
body += "<p class='detail'><b>Address:</b> " + address + "</p>";
body += "<p class='detail'><b>Source:</b> " + srcCountry + "</p>";
body += "<p class='detail'><b>Destination:</b> " + destination + "</p>";
body += "<p class='detail'><b>Transportation Type:</b> " + transport + "</p>";
body += "<p class='detail'><b>Accommodation Type:</b> " + accommodation + "</p>"; 
body += "<div class='footer'><p>Thank you for booking with us.</p>";
body += "<p>Best regards,<br/>Tourist Destination</p></div>";
body += "</div></body></html>";





    Properties props = new Properties();
    props.put("mail.smtp.auth", "true");
    props.put("mail.smtp.starttls.enable", "true");
    props.put("mail.smtp.host", host);
    props.put("mail.smtp.port", "587");

    Session session = Session.getInstance(props, new javax.mail.Authenticator() {
        protected PasswordAuthentication getPasswordAuthentication() {
            return new PasswordAuthentication(username, password);
        }
    });

    Message message = new MimeMessage(session);
    message.setFrom(new InternetAddress(username));
    message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
    message.setSubject("Ticket Booking Updation Confirmation");
    
    message.setContent(body, "text/html");

   


    
    // Enable debug for troubleshooting email issues
    // session.setDebug(true);
    Transport.send(message);
}
%>
