package TouristDestination.util;

import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

/**
 * Email Configuration Utility
 * Centralizes email settings and provides helper methods for sending emails
 */
public class EmailConfig {
    
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    
    /**
     * Get email session with authentication
     */
    public static Session getEmailSession() throws MessagingException {
        // Get email credentials from environment variables
        final String emailUsername = System.getenv("EMAIL_USERNAME");
        final String emailPassword = System.getenv("EMAIL_PASSWORD");
        
        System.out.println("EmailConfig: EMAIL_USERNAME from env = " + emailUsername);
        System.out.println("EmailConfig: EMAIL_PASSWORD configured = " + (emailPassword != null ? "YES" : "NO"));
        
        // Validate email credentials
        if (emailUsername == null || emailPassword == null) {
            System.err.println("EmailConfig: Missing email credentials - USERNAME: " + emailUsername + ", PASSWORD: " + (emailPassword != null ? "SET" : "NOT SET"));
            throw new MessagingException("Email credentials not configured. Please set EMAIL_USERNAME and EMAIL_PASSWORD environment variables.");
        }
        
        // Email configuration with timeouts
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);
        props.put("mail.smtp.ssl.trust", SMTP_HOST);
        props.put("mail.smtp.ssl.protocols", "TLSv1.2");
        
        // Add timeouts to prevent hanging
        props.put("mail.smtp.connectiontimeout", "10000"); // 10 seconds
        props.put("mail.smtp.timeout", "10000"); // 10 seconds
        props.put("mail.smtp.writetimeout", "10000"); // 10 seconds
        
        return Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(emailUsername, emailPassword);
            }
        });
    }
    
    /**
     * Get sender email address
     */
    public static String getSenderEmail() {
        String emailUsername = System.getenv("EMAIL_USERNAME");
        System.out.println("EmailConfig: Environment EMAIL_USERNAME = " + emailUsername);
        return emailUsername != null ? emailUsername : "touristdestination@gmail.com";
    }
    
    /**
     * Send booking confirmation email
     */
    public static void sendBookingConfirmation(String recipientEmail, long bookingId, 
            String firstName, String lastName, String travelDate, String destination, 
            String transport, String accommodation) throws MessagingException {
        
        System.out.println("EmailConfig: Starting email send process...");
        
        try {
            System.out.println("EmailConfig: Getting email session...");
            Session session = getEmailSession();
            String senderEmail = getSenderEmail();
            
            System.out.println("EmailConfig: Creating message from " + senderEmail + " to " + recipientEmail);
            
            // Create message
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(senderEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
            message.setSubject("Booking Confirmation - TouristDestination (ID: " + bookingId + ")");
            
            System.out.println("EmailConfig: Creating email content...");
            // Create email content
            String emailContent = createBookingConfirmationHTML(bookingId, firstName, lastName, 
                    travelDate, destination, transport, accommodation);
            message.setContent(emailContent, "text/html; charset=utf-8");
            
            System.out.println("EmailConfig: Sending message via Transport.send()...");
            // Send message
            Transport.send(message);
            System.out.println("EmailConfig: Message sent successfully!");
            
        } catch (MessagingException e) {
            System.err.println("EmailConfig: MessagingException occurred: " + e.getMessage());
            throw e;
        } catch (Exception e) {
            System.err.println("EmailConfig: Unexpected exception occurred: " + e.getMessage());
            e.printStackTrace();
            throw new MessagingException("Unexpected error during email sending", e);
        }
    }
    
    /**
     * Send booking update notification email
     */
    public static void sendBookingUpdate(String recipientEmail, long bookingId, 
            String firstName, String lastName, String travelDate, String destination, 
            String transport, String accommodation) throws MessagingException {
        
        Session session = getEmailSession();
        String senderEmail = getSenderEmail();
        
        // Create message
        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(senderEmail));
        message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
        message.setSubject("Booking Update Confirmation - TouristDestination (ID: " + bookingId + ")");
        
        // Create email content
        String emailContent = createBookingUpdateHTML(bookingId, firstName, lastName, 
                travelDate, destination, transport, accommodation);
        message.setContent(emailContent, "text/html; charset=utf-8");
        
        // Send message
        Transport.send(message);
    }
    
    /**
     * Create HTML content for booking confirmation email
     */
    private static String createBookingConfirmationHTML(long bookingId, String firstName, 
            String lastName, String travelDate, String destination, String transport, String accommodation) {
        
        StringBuilder html = new StringBuilder();
        html.append("<!DOCTYPE html>");
        html.append("<html><head><meta charset='UTF-8'>");
        html.append("<title>Booking Confirmation</title>");
        html.append("<style>");
        html.append("body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; line-height: 1.6; color: #333; margin: 0; padding: 20px; background-color: #f4f4f4; }");
        html.append(".container { max-width: 600px; margin: 0 auto; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 0 20px rgba(0,0,0,0.1); }");
        html.append(".header { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 30px; text-align: center; }");
        html.append(".header h1 { margin: 0; font-size: 28px; }");
        html.append(".content { padding: 30px; }");
        html.append(".booking-card { background: #f8f9fa; padding: 20px; border-radius: 8px; margin: 20px 0; border-left: 4px solid #667eea; }");
        html.append(".detail { margin: 10px 0; }");
        html.append(".label { font-weight: bold; color: #667eea; display: inline-block; width: 120px; }");
        html.append(".value { color: #333; }");
        html.append(".footer { background: #f8f9fa; padding: 20px; text-align: center; color: #666; border-top: 1px solid #eee; }");
        html.append(".btn { display: inline-block; padding: 12px 24px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; margin: 10px 0; }");
        html.append("</style></head><body>");
        
        html.append("<div class='container'>");
        html.append("<div class='header'>");
        html.append("<h1>🎉 Booking Confirmed!</h1>");
        html.append("<p>Your adventure awaits</p>");
        html.append("</div>");
        
        html.append("<div class='content'>");
        html.append("<p>Dear ").append(firstName).append(" ").append(lastName).append(",</p>");
        html.append("<p>Great news! Your booking has been confirmed. We're excited to help you create unforgettable memories.</p>");
        
        html.append("<div class='booking-card'>");
        html.append("<h3 style='margin-top: 0; color: #667eea;'>📋 Booking Details</h3>");
        html.append("<div class='detail'><span class='label'>Booking ID:</span><span class='value'>").append(bookingId).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Traveler:</span><span class='value'>").append(firstName).append(" ").append(lastName).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Travel Date:</span><span class='value'>").append(travelDate).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Destination:</span><span class='value'>").append(destination).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Transport:</span><span class='value'>").append(transport).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Accommodation:</span><span class='value'>").append(accommodation).append("</span></div>");
        html.append("</div>");
        
        html.append("<p>Our team will contact you soon with detailed itinerary and payment information.</p>");
        html.append("<p>If you have any questions, please don't hesitate to reach out to us.</p>");
        html.append("<p>Safe travels!</p>");
        html.append("<p><strong>The TouristDestination Team</strong></p>");
        html.append("</div>");
        
        html.append("<div class='footer'>");
        html.append("<p>&copy; 2024 TouristDestination. All rights reserved.</p>");
        html.append("<p>This is an automated message. Please do not reply to this email.</p>");
        html.append("</div>");
        html.append("</div>");
        
        html.append("</body></html>");
        return html.toString();
    }
    
    /**
     * Create HTML content for booking update email
     */
    private static String createBookingUpdateHTML(long bookingId, String firstName, 
            String lastName, String travelDate, String destination, String transport, String accommodation) {
        
        StringBuilder html = new StringBuilder();
        html.append("<!DOCTYPE html>");
        html.append("<html><head><meta charset='UTF-8'>");
        html.append("<title>Booking Update Confirmation</title>");
        html.append("<style>");
        html.append("body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; line-height: 1.6; color: #333; margin: 0; padding: 20px; background-color: #f4f4f4; }");
        html.append(".container { max-width: 600px; margin: 0 auto; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 0 20px rgba(0,0,0,0.1); }");
        html.append(".header { background: linear-gradient(135deg, #28a745 0%, #20c997 100%); color: white; padding: 30px; text-align: center; }");
        html.append(".header h1 { margin: 0; font-size: 28px; }");
        html.append(".content { padding: 30px; }");
        html.append(".booking-card { background: #f8f9fa; padding: 20px; border-radius: 8px; margin: 20px 0; border-left: 4px solid #28a745; }");
        html.append(".detail { margin: 10px 0; }");
        html.append(".label { font-weight: bold; color: #28a745; display: inline-block; width: 120px; }");
        html.append(".value { color: #333; }");
        html.append(".footer { background: #f8f9fa; padding: 20px; text-align: center; color: #666; border-top: 1px solid #eee; }");
        html.append("</style></head><body>");
        
        html.append("<div class='container'>");
        html.append("<div class='header'>");
        html.append("<h1>✅ Booking Updated!</h1>");
        html.append("<p>Your changes have been saved</p>");
        html.append("</div>");
        
        html.append("<div class='content'>");
        html.append("<p>Dear ").append(firstName).append(" ").append(lastName).append(",</p>");
        html.append("<p>Your booking has been successfully updated. Here are your current booking details:</p>");
        
        html.append("<div class='booking-card'>");
        html.append("<h3 style='margin-top: 0; color: #28a745;'>📋 Updated Booking Details</h3>");
        html.append("<div class='detail'><span class='label'>Booking ID:</span><span class='value'>").append(bookingId).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Traveler:</span><span class='value'>").append(firstName).append(" ").append(lastName).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Travel Date:</span><span class='value'>").append(travelDate).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Destination:</span><span class='value'>").append(destination).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Transport:</span><span class='value'>").append(transport).append("</span></div>");
        html.append("<div class='detail'><span class='label'>Accommodation:</span><span class='value'>").append(accommodation).append("</span></div>");
        html.append("</div>");
        
        html.append("<p>If you have any questions about these changes, please contact us.</p>");
        html.append("<p>Thank you for choosing TouristDestination!</p>");
        html.append("<p><strong>The TouristDestination Team</strong></p>");
        html.append("</div>");
        
        html.append("<div class='footer'>");
        html.append("<p>&copy; 2024 TouristDestination. All rights reserved.</p>");
        html.append("<p>This is an automated message. Please do not reply to this email.</p>");
        html.append("</div>");
        html.append("</div>");
        
        html.append("</body></html>");
        return html.toString();
    }
}