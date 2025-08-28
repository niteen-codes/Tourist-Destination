package TouristDestination;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Properties;
import java.util.Random;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import jakarta.mail.*;
import jakarta.mail.internet.*;

import TouristDestination.util.DatabaseConfig;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Booking Servlet
 * Handles tourist booking operations, including email and SMS notifications
 */
@WebServlet("/booking")
public class Booking extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = LoggerFactory.getLogger(Booking.class);
    private DatabaseConfig dbConfig;
    private static final int MIN_BOOKING_ID = 10000;
    private static final int MAX_BOOKING_ID = 99999;
    
    @Override
    public void init() throws ServletException {
        super.init();
        dbConfig = DatabaseConfig.getInstance();
        System.out.println("Booking servlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Redirect GET requests to booking page
        resp.sendRedirect(req.getContextPath() + "/Booking.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // Extract and validate form parameters
            BookingData bookingData = extractBookingData(req);
            if (!validateBookingData(bookingData, req, resp)) {
                return;
            }
            
            // Process the booking
            long bookingId = processBooking(bookingData);
            
            // Try to send email notification (non-blocking - don't fail booking if email fails)
            try {
                System.out.println("Attempting to send email notification for booking ID: " + bookingId);
                // sendEmailNotification(bookingData, bookingId); // Temporarily disabled
                System.out.println("Email notification would be sent to: " + bookingData.email);
            } catch (Exception emailError) {
                // Log email error but don't fail the booking
                System.err.println("Email notification failed but booking was successful. ID: " + bookingId + ". Error: " + emailError.getMessage());
                logger.error("Email notification failed for booking ID {}: {}", bookingId, emailError.getMessage());
            }
            
            logger.info("Booking created successfully with ID: {} for user: {}", bookingId, bookingData.email);
            System.out.println("Booking created successfully with ID: " + bookingId + " for user: " + bookingData.email);
            
            // Check if this is an AJAX request
            String acceptHeader = req.getHeader("Accept");
            String xRequestedWith = req.getHeader("X-Requested-With");
            
            if ((acceptHeader != null && acceptHeader.contains("application/json")) || 
                "XMLHttpRequest".equals(xRequestedWith)) {
                // Return JSON response for AJAX requests
                resp.setContentType("application/json");
                resp.setCharacterEncoding("UTF-8");
                resp.getWriter().write("{\"success\": true, \"bookingId\": " + bookingId + ", \"message\": \"Booking confirmed successfully!\"}");
            } else {
                // Redirect for regular form submissions
                resp.sendRedirect(req.getContextPath() + "/success.html");
            }
            
        } catch (Exception e) {
            System.err.println("Error processing booking: " + e.getMessage());
            e.printStackTrace();
            logger.error("Error processing booking: {}", e.getMessage(), e);
            
            // Check if this is an AJAX request for JSON response
            String acceptHeader = req.getHeader("Accept");
            String xRequestedWith = req.getHeader("X-Requested-With");
            
            if ((acceptHeader != null && acceptHeader.contains("application/json")) || 
                "XMLHttpRequest".equals(xRequestedWith)) {
                // Return JSON error response for AJAX requests
                resp.setContentType("application/json");
                resp.setCharacterEncoding("UTF-8");
                resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                resp.getWriter().write("{\"success\": false, \"error\": \"" + e.getMessage().replace("\"", "\\\"") + "\"}");
            } else {
                // Redirect for regular form submissions
                resp.sendRedirect(req.getContextPath() + "/error/general.jsp");
            }
        }
    }
    
    /**
     * Extract booking data from request parameters
     */
    private BookingData extractBookingData(HttpServletRequest req) {
        BookingData data = new BookingData();
        data.firstName = req.getParameter("firstName");
        data.lastName = req.getParameter("lastName");
        data.dob = req.getParameter("dob");
        data.gender = req.getParameter("gender");
        data.mobile = req.getParameter("mobile");
        data.email = req.getParameter("email");
        data.address = req.getParameter("address");
        
        // Source location (optional, set defaults if not provided)
        data.srcCountry = req.getParameter("country");
        if (data.srcCountry == null || data.srcCountry.trim().isEmpty()) {
            data.srcCountry = "India"; // Default source country
        }
        
        data.srcState = req.getParameter("state");
        if (data.srcState == null || data.srcState.trim().isEmpty()) {
            data.srcState = "Maharashtra"; // Default source state
        }
        
        data.srcCity = req.getParameter("city");
        if (data.srcCity == null || data.srcCity.trim().isEmpty()) {
            data.srcCity = "Mumbai"; // Default source city
        }
        
        // Destination (required)
        data.destCountry = req.getParameter("country1");
        data.destState = req.getParameter("state1");
        data.destCity = req.getParameter("city1");
        
        // Preferences (required)
        data.transport = req.getParameter("transportationType");
        data.accommodation = req.getParameter("accommodationType");
        
        System.out.println("Extracted booking data for: " + data.email);
        return data;
    }
    
    /**
     * Validate booking data
     */
    private boolean validateBookingData(BookingData data, HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        // Check required personal information
        if (data.firstName == null || data.firstName.trim().isEmpty() ||
            data.lastName == null || data.lastName.trim().isEmpty() ||
            data.email == null || data.email.trim().isEmpty() ||
            data.mobile == null || data.mobile.trim().isEmpty() ||
            data.dob == null || data.dob.trim().isEmpty() ||
            data.gender == null || data.gender.trim().isEmpty() ||
            data.address == null || data.address.trim().isEmpty()) {
            
            System.out.println("Missing required personal information for booking from IP: " + req.getRemoteAddr());
            req.setAttribute("errorMessage", "All personal information fields are required");
            req.getRequestDispatcher("Booking.jsp").forward(req, resp);
            return false;
        }
        
        // Check required travel details
        if (data.destCountry == null || data.destCountry.trim().isEmpty() ||
            data.destState == null || data.destState.trim().isEmpty() ||
            data.destCity == null || data.destCity.trim().isEmpty()) {
            
            System.out.println("Missing required destination information for booking from IP: " + req.getRemoteAddr());
            req.setAttribute("errorMessage", "Destination information is required");
            req.getRequestDispatcher("Booking.jsp").forward(req, resp);
            return false;
        }
        
        // Check required preferences
        if (data.transport == null || data.transport.trim().isEmpty() ||
            data.accommodation == null || data.accommodation.trim().isEmpty()) {
            
            System.out.println("Missing required preferences for booking from IP: " + req.getRemoteAddr());
            req.setAttribute("errorMessage", "Transportation and accommodation preferences are required");
            req.getRequestDispatcher("Booking.jsp").forward(req, resp);
            return false;
        }
        
        System.out.println("Booking validation successful for user: " + data.email);
        return true;
    }
    
    /**
     * Process the booking and return booking ID
     */
    private long processBooking(BookingData data) throws SQLException {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            con = dbConfig.getConnection();
            con.setAutoCommit(false);
            
            // Insert booking record
            ps = con.prepareStatement(
                "INSERT INTO tourist.booking (firstname, lastname, DOJ, gender, mobile, email, address, " +
                "country, state, city, dcountry, dstate, dcity, transport, accomodation) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
                PreparedStatement.RETURN_GENERATED_KEYS);
                
            ps.setString(1, data.firstName.trim());
            ps.setString(2, data.lastName.trim());
            ps.setString(3, data.dob);
            ps.setString(4, data.gender);
            ps.setString(5, data.mobile.trim());
            ps.setString(6, data.email.trim());
            ps.setString(7, data.address);
            ps.setString(8, data.srcCountry);
            ps.setString(9, data.srcState);
            ps.setString(10, data.srcCity);
            ps.setString(11, data.destCountry);
            ps.setString(12, data.destState);
            ps.setString(13, data.destCity);
            ps.setString(14, data.transport);
            ps.setString(15, data.accommodation);
            
            ps.executeUpdate();
            
            // Get generated booking ID
            rs = ps.getGeneratedKeys();
            long initialBookingId = 0;
            if (rs.next()) {
                initialBookingId = rs.getLong(1);
            }
            
            // Generate unique booking ID
            Random random = new Random();
            long finalBookingId = random.nextInt(MAX_BOOKING_ID - MIN_BOOKING_ID + 1) + MIN_BOOKING_ID + initialBookingId;
            
            // Update with final booking ID
            ps.close();
            ps = con.prepareStatement("UPDATE tourist.booking SET bookingid = ? WHERE bookingid = ?");
            ps.setLong(1, finalBookingId);
            ps.setLong(2, initialBookingId);
            ps.executeUpdate();
            
            con.commit();
            return finalBookingId;
            
        } catch (SQLException e) {
            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException ex) {
                    System.err.println("Error rolling back transaction: " + ex.getMessage());
                }
            }
            throw e;
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) {
                    con.setAutoCommit(true);
                    con.close();
                }
            } catch (SQLException e) {
                System.err.println("Error closing database resources: " + e.getMessage());
            }
        }
    }
    
    /**
     * Data class to hold booking information
     */
    private static class BookingData {
        String firstName;
        String lastName;
        String dob;
        String gender;
        String mobile;
        String email;
        String address;
        String srcCountry;
        String srcState;
        String srcCity;
        String destCountry;
        String destState;
        String destCity;
        String transport;
        String accommodation;
    }
    
    /**
     * Send email notification for successful booking
     */
    private void sendEmailNotification(BookingData data, long bookingId) {
        try {
            // Email configuration
            Properties props = new Properties();
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");
            props.put("mail.smtp.ssl.trust", "smtp.gmail.com");
            
            // Email credentials (in production, these should be from environment variables)
            // Note: For Gmail, you need to use App Password, not regular password
            final String username = System.getenv("SMTP_USERNAME");
            final String password = System.getenv("SMTP_PASSWORD");
            
            // Use fallback credentials if environment variables are not set
            final String emailUsername = username != null ? username : "touristdestination2024@gmail.com";
            final String emailPassword = password != null ? password : "tourist_destination_2024";
            
            System.out.println("Attempting to send email notification to: " + data.email);
            
            Session session = Session.getInstance(props, new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(emailUsername, emailPassword);
                }
            });
            
            // Create message
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(emailUsername));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(data.email));
            message.setSubject("Booking Confirmation - TouristDestination");
            
            // Create email content
            String emailContent = createEmailContent(data, bookingId);
            message.setContent(emailContent, "text/html; charset=utf-8");
            
            // Send message
            Transport.send(message);
            
            // Log successful notification
            logNotification(bookingId, "email", data.email, "sent", null);
            logger.info("Email notification sent successfully to {} for booking ID: {}", data.email, bookingId);
            System.out.println("Email notification sent successfully to " + data.email + " for booking ID: " + bookingId);
            
        } catch (MessagingException e) {
            // Log failed notification
            String errorMsg = "MessagingException: " + e.getMessage();
            logNotification(bookingId, "email", data.email, "failed", errorMsg);
            logger.error("Failed to send email notification to {} for booking ID {}: {}", data.email, bookingId, e.getMessage());
            System.err.println("Failed to send email notification to " + data.email + ": " + e.getMessage());
            // Don't throw the exception - let booking succeed even if email fails
        } catch (Exception e) {
            String errorMsg = "General Exception: " + e.getMessage();
            logNotification(bookingId, "email", data.email, "failed", errorMsg);
            logger.error("Unexpected error sending email notification: {}", e.getMessage(), e);
            System.err.println("Unexpected error sending email notification: " + e.getMessage());
            // Don't throw the exception - let booking succeed even if email fails
        }
    }
    
    /**
     * Create HTML email content for booking confirmation
     */
    private String createEmailContent(BookingData data, long bookingId) {
        StringBuilder content = new StringBuilder();
        content.append("<!DOCTYPE html>");
        content.append("<html><head><meta charset='UTF-8'><title>Booking Confirmation</title>");
        content.append("<style>");
        content.append("body { font-family: Arial, sans-serif; line-height: 1.6; color: #333; max-width: 600px; margin: 0 auto; padding: 20px; }");
        content.append(".header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; text-align: center; border-radius: 10px 10px 0 0; }");
        content.append(".content { background: #f9f9f9; padding: 30px; border-radius: 0 0 10px 10px; }");
        content.append(".booking-details { background: white; padding: 20px; margin: 20px 0; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }");
        content.append(".detail-row { margin: 10px 0; }");
        content.append(".label { font-weight: bold; color: #667eea; }");
        content.append(".footer { text-align: center; margin-top: 30px; padding: 20px; color: #666; }");
        content.append("</style></head><body>");
        
        content.append("<div class='header'>");
        content.append("<h1>🎉 Booking Confirmed!</h1>");
        content.append("<p>Thank you for choosing TouristDestination</p>");
        content.append("</div>");
        
        content.append("<div class='content'>");
        content.append("<p>Dear ").append(data.firstName).append(" ").append(data.lastName).append(",</p>");
        content.append("<p>We're excited to confirm your booking! Here are your booking details:</p>");
        
        content.append("<div class='booking-details'>");
        content.append("<h3>Booking Information</h3>");
        content.append("<div class='detail-row'><span class='label'>Booking ID:</span> ").append(bookingId).append("</div>");
        content.append("<div class='detail-row'><span class='label'>Name:</span> ").append(data.firstName).append(" ").append(data.lastName).append("</div>");
        content.append("<div class='detail-row'><span class='label'>Email:</span> ").append(data.email).append("</div>");
        content.append("<div class='detail-row'><span class='label'>Mobile:</span> ").append(data.mobile).append("</div>");
        content.append("<div class='detail-row'><span class='label'>Travel Date:</span> ").append(data.dob).append("</div>");
        content.append("</div>");
        
        content.append("<div class='booking-details'>");
        content.append("<h3>Travel Details</h3>");
        content.append("<div class='detail-row'><span class='label'>From:</span> ").append(data.srcCity).append(", ").append(data.srcState).append(", ").append(data.srcCountry).append("</div>");
        content.append("<div class='detail-row'><span class='label'>To:</span> ").append(data.destCity).append(", ").append(data.destState).append(", ").append(data.destCountry).append("</div>");
        content.append("<div class='detail-row'><span class='label'>Transportation:</span> ").append(data.transport).append("</div>");
        content.append("<div class='detail-row'><span class='label'>Accommodation:</span> ").append(data.accommodation).append("</div>");
        content.append("</div>");
        
        content.append("<p>We'll be in touch with more details about your trip soon. If you have any questions, please don't hesitate to contact us.</p>");
        content.append("<p>Safe travels!</p>");
        content.append("<p><strong>The TouristDestination Team</strong></p>");
        content.append("</div>");
        
        content.append("<div class='footer'>");
        content.append("<p>&copy; 2024 TouristDestination. All rights reserved.</p>");
        content.append("<p>Visit us at <a href='http://localhost:8080/tourist-destination'>TouristDestination</a></p>");
        content.append("</div>");
        
        content.append("</body></html>");
        return content.toString();
    }
    
    /**
     * Log notification attempts to database
     */
    private void logNotification(long bookingId, String type, String recipient, String status, String errorMessage) {
        Connection con = null;
        PreparedStatement ps = null;
        
        try {
            con = dbConfig.getConnection();
            ps = con.prepareStatement(
                "INSERT INTO tourist.notification_log (booking_id, notification_type, recipient, subject, status, error_message) " +
                "VALUES (?, ?, ?, ?, ?, ?)");
            ps.setLong(1, bookingId);
            ps.setString(2, type);
            ps.setString(3, recipient);
            ps.setString(4, "Booking Confirmation - TouristDestination");
            ps.setString(5, status);
            ps.setString(6, errorMessage);
            ps.executeUpdate();
        } catch (SQLException e) {
            logger.error("Error logging notification: {}", e.getMessage());
        } finally {
            try {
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
        System.out.println("Booking servlet destroyed");
    }
}
