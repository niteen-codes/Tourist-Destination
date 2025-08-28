package TouristDestination;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Random;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import TouristDestination.util.DatabaseConfig;

/**
 * Simple Booking Test Servlet
 * Tests basic booking functionality without notifications
 */
@WebServlet("/booking-test")
public class BookingTest extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private DatabaseConfig dbConfig;
    private static final int MIN_BOOKING_ID = 10000;
    private static final int MAX_BOOKING_ID = 99999;
    
    @Override
    public void init() throws ServletException {
        super.init();
        dbConfig = DatabaseConfig.getInstance();
        System.out.println("BookingTest servlet initialized");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        out.println("<html><body>");
        out.println("<h2>Booking Test Servlet</h2>");
        out.println("<p>POST a booking request to test functionality</p>");
        out.println("</body></html>");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();
        
        try {
            out.println("<html><body>");
            out.println("<h2>Booking Test Results</h2>");
            
            // Extract form parameters
            String firstName = req.getParameter("firstName");
            String lastName = req.getParameter("lastName");
            String dob = req.getParameter("dob");
            String gender = req.getParameter("gender");
            String mobile = req.getParameter("mobile");
            String email = req.getParameter("email");
            String address = req.getParameter("address");
            
            String srcCountry = req.getParameter("country");
            if (srcCountry == null || srcCountry.trim().isEmpty()) {
                srcCountry = "India";
            }
            
            String srcState = req.getParameter("state");
            if (srcState == null || srcState.trim().isEmpty()) {
                srcState = "Maharashtra";
            }
            
            String srcCity = req.getParameter("city");
            if (srcCity == null || srcCity.trim().isEmpty()) {
                srcCity = "Mumbai";
            }
            
            String destCountry = req.getParameter("country1");
            String destState = req.getParameter("state1");
            String destCity = req.getParameter("city1");
            String transport = req.getParameter("transportationType");
            String accommodation = req.getParameter("accommodationType");
            
            out.println("<h3>Received Parameters:</h3>");
            out.println("<p>Name: " + firstName + " " + lastName + "</p>");
            out.println("<p>Email: " + email + "</p>");
            out.println("<p>Mobile: " + mobile + "</p>");
            out.println("<p>Journey Date: " + dob + "</p>");
            out.println("<p>From: " + srcCity + ", " + srcState + ", " + srcCountry + "</p>");
            out.println("<p>To: " + destCity + ", " + destState + ", " + destCountry + "</p>");
            out.println("<p>Transport: " + transport + "</p>");
            out.println("<p>Accommodation: " + accommodation + "</p>");
            
            // Validate required fields
            if (firstName == null || firstName.trim().isEmpty() ||
                lastName == null || lastName.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                mobile == null || mobile.trim().isEmpty() ||
                dob == null || dob.trim().isEmpty() ||
                gender == null || gender.trim().isEmpty() ||
                address == null || address.trim().isEmpty()) {
                
                out.println("<h3 style='color: red;'>Validation Failed</h3>");
                out.println("<p>Missing required personal information fields</p>");
                out.println("</body></html>");
                return;
            }
            
            if (destCountry == null || destCountry.trim().isEmpty() ||
                destState == null || destState.trim().isEmpty() ||
                destCity == null || destCity.trim().isEmpty()) {
                
                out.println("<h3 style='color: red;'>Validation Failed</h3>");
                out.println("<p>Missing required destination information</p>");
                out.println("</body></html>");
                return;
            }
            
            if (transport == null || transport.trim().isEmpty() ||
                accommodation == null || accommodation.trim().isEmpty()) {
                
                out.println("<h3 style='color: red;'>Validation Failed</h3>");
                out.println("<p>Missing required transportation and accommodation preferences</p>");
                out.println("</body></html>");
                return;
            }
            
            out.println("<h3 style='color: green;'>Validation Passed</h3>");
            
            // Test database connection
            try (Connection con = dbConfig.getConnection()) {
                out.println("<h3 style='color: green;'>Database Connection: SUCCESS</h3>");
                
                // Test database insertion
                String sql = "INSERT INTO tourist.booking (firstname, lastname, DOJ, gender, mobile, email, address, " +
                            "country, state, city, dcountry, dstate, dcity, transport, accomodation) " +
                            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
                
                try (PreparedStatement ps = con.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, firstName.trim());
                    ps.setString(2, lastName.trim());
                    ps.setString(3, dob);
                    ps.setString(4, gender);
                    ps.setString(5, mobile.trim());
                    ps.setString(6, email.trim());
                    ps.setString(7, address);
                    ps.setString(8, srcCountry);
                    ps.setString(9, srcState);
                    ps.setString(10, srcCity);
                    ps.setString(11, destCountry);
                    ps.setString(12, destState);
                    ps.setString(13, destCity);
                    ps.setString(14, transport);
                    ps.setString(15, accommodation);
                    
                    int rowsAffected = ps.executeUpdate();
                    out.println("<h3 style='color: green;'>Database Insert: SUCCESS</h3>");
                    out.println("<p>Rows affected: " + rowsAffected + "</p>");
                    
                    // Get generated ID
                    try (ResultSet rs = ps.getGeneratedKeys()) {
                        if (rs.next()) {
                            long bookingId = rs.getLong(1);
                            out.println("<p>Generated Booking ID: " + bookingId + "</p>");
                        }
                    }
                }
                
            } catch (SQLException e) {
                out.println("<h3 style='color: red;'>Database Error</h3>");
                out.println("<p>Error: " + e.getMessage() + "</p>");
                e.printStackTrace();
            }
            
            out.println("</body></html>");
            
        } catch (Exception e) {
            out.println("<h3 style='color: red;'>General Error</h3>");
            out.println("<p>Error: " + e.getMessage() + "</p>");
            e.printStackTrace();
            out.println("</body></html>");
        }
    }
}