<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="TouristDestination.util.EmailConfig" %>
<%@ page import="jakarta.mail.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Email Test - TouristDestination</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .container { max-width: 800px; margin: 0 auto; }
        .result { padding: 20px; margin: 20px 0; border-radius: 8px; }
        .success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .info { background: #d1ecf1; color: #0c5460; border: 1px solid #bee5eb; }
        pre { background: #f8f9fa; padding: 15px; border-radius: 4px; overflow-x: auto; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Email Configuration Test</h1>
        
        <%
        String testEmail = request.getParameter("email");
        if (testEmail != null && !testEmail.trim().isEmpty()) {
        %>
            <div class="info">
                <h3>Testing Email Send to: <%= testEmail %></h3>
            </div>
            
            <%
            try {
                // Test email configuration
                out.println("<div class='info'><h4>Environment Variables:</h4>");
                out.println("<pre>");
                out.println("EMAIL_USERNAME: " + System.getenv("EMAIL_USERNAME"));
                out.println("EMAIL_PASSWORD: " + (System.getenv("EMAIL_PASSWORD") != null ? "SET (length: " + System.getenv("EMAIL_PASSWORD").length() + ")" : "NOT SET"));
                out.println("</pre></div>");
                
                // Test email session
                Session emailSession = EmailConfig.getEmailSession();
                out.println("<div class='success'>✓ Email session created successfully</div>");
                
                // Test sending email
                EmailConfig.sendBookingConfirmation(
                    testEmail.trim(),
                    12345L,
                    "Test",
                    "User", 
                    "2024-12-01",
                    "Paris, France",
                    "Flight",
                    "Hotel"
                );
                
                out.println("<div class='success'>");
                out.println("<h3>✓ Email Sent Successfully!</h3>");
                out.println("<p>Test booking confirmation email has been sent to: <strong>" + testEmail + "</strong></p>");
                out.println("<p>Please check your inbox (and spam folder) for the email.</p>");
                out.println("</div>");
                
            } catch (Exception e) {
                out.println("<div class='error'>");
                out.println("<h3>✗ Email Test Failed</h3>");
                out.println("<p><strong>Error:</strong> " + e.getMessage() + "</p>");
                out.println("<pre>");
                e.printStackTrace(new java.io.PrintWriter(out));
                out.println("</pre>");
                out.println("</div>");
            }
            %>
        <% } else { %>
            <div class="info">
                <h3>Email Configuration Status:</h3>
                <pre>
EMAIL_USERNAME: <%= System.getenv("EMAIL_USERNAME") %>
EMAIL_PASSWORD: <%= System.getenv("EMAIL_PASSWORD") != null ? "SET (length: " + System.getenv("EMAIL_PASSWORD").length() + ")" : "NOT SET" %>
                </pre>
            </div>
            
            <form method="post" style="margin: 30px 0;">
                <h3>Test Email Sending:</h3>
                <p>
                    <label for="email">Enter your email address to test:</label><br>
                    <input type="email" id="email" name="email" required style="width: 300px; padding: 8px; margin: 10px 0;">
                </p>
                <p>
                    <button type="submit" style="padding: 10px 20px; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer;">
                        Send Test Email
                    </button>
                </p>
            </form>
        <% } %>
        
        <div style="margin-top: 40px; padding-top: 20px; border-top: 1px solid #ddd;">
            <p><a href="HomePage.jsp">← Back to Home</a></p>
        </div>
    </div>
</body>
</html>