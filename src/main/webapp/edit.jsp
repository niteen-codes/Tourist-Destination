<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="WEB-INF/includes/dbConnection.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
    <style type="text/css">
    body {
            font-family: Arial, sans-serif;
            background-color: #f0f8ff; 
            margin: 0;
            padding: 0;
            color: #333;
        }

        .container {
            width: 50%;
            margin: auto;
            padding-top: 20px;
        }

        .booking-form {
            background: #fff; 
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin-bottom: 20px;
        }

        .booking-form h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #007bff; 
        }

        .booking-form label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .booking-form input[type="text"],
        .booking-form input[type="email"],
        .booking-form input[type="number"],
        .booking-form input[type="date"],
        .booking-form select,
        .booking-form textarea {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ced4da; 
            border-radius: 5px;
            box-sizing: border-box; 
            font-size: 16px;
            color: #495057; 
        }

        .booking-form select {
            appearance: none;
            -webkit-appearance: none; 
            -moz-appearance: none; 
            background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="%23333" class="bi bi-caret-down" viewBox="0 0 16 16"><path d="M5 8.828L.354 4.182a.5.5 0 01.708-.708L5 7.414l4.938-4.94a.5.5 0 11.707.708L5.707 8.828a.5.5 0 01-.707 0z"/><path d="M5 7.828L.354 3.182a.5.5 0 01.708-.708L5 6.414l4.938-4.94a.5.5 0 11.707.708L5.707 7.828a.5.5 0 01-.707 0z"/></svg>') no-repeat right 10px center;
            background-size: 16px;
        }

        .booking-form button {
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 5px;
            background-color: #007bff;
            color: #fff;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .booking-form button:hover {
            background-color: #0056b3;
        }

        .booking-form .icon {
            margin-right: 10px;
        }
        
        .booking-form input[type="submit"] {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 5px;
    background-color: #007bff;
    color: #fff;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s;
}

.booking-form input[type="submit"]:hover {
    background-color: #0056b3;
}
        
    </style>
</head>
<body>
    <div class="container">
        <div class="booking-form">
            <h2>Update Tourist</h2>
            <form method="post" action="update.jsp">
                <% 
                    int bookingid =Integer.parseInt(request.getParameter("bookingid")) ;
                    try {
                        Connection con = getDbConnection();
                        PreparedStatement pstmt = con.prepareStatement("SELECT * FROM tourist.booking WHERE bookingid=?");
                        pstmt.setInt(1, bookingid);
                        ResultSet rs = pstmt.executeQuery();
                        if (rs.next()) {
                %>
                <label for="firstName">Booking ID:</label>
                <input type="text" id="bookingId" name="bookingid"  readonly required value="<%= rs.getString("bookingid") %>">
                
                <label for="firstName">First Name:</label>
                <input type="text" id="firstName" name="firstName" required value="<%= rs.getString("firstname") %>">

                <label for="lastName">Last Name:</label>
                <input type="text" id="lastName" name="lastName" required value="<%= rs.getString("lastname") %>">

                <label for="dob">Date of Journey:</label>
                <input type="date" id="dob" name="dob" required value="<%= rs.getString("DOJ") %>">

                <label for="gender">Gender:</label>
                <select id="gender" name="gender" required>
                    <option value="Male" <% if(rs.getString("gender").equals("Male")) out.print("selected"); %>>Male</option>
                    <option value="Female" <% if(rs.getString("gender").equals("Female")) out.print("selected"); %>>Female</option>
                    <option value="Other" <% if(rs.getString("gender").equals("Other")) out.print("selected"); %>>Other</option>
                </select>

                <label for="mobile">Mobile Number:</label>
                <input type="text" id="mobile" name="mobile" required value="<%= rs.getString("mobile") %>">

                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required value="<%= rs.getString("email") %>">
                            <label for="address">Address:</label>
            <textarea id="address" name="address" rows="4" required><%= rs.getString("address") %></textarea>

             <label for="source">Source:</label>
                <select id="source" name="country" onchange="populateStates()" required>
                    <option value="">Select Country</option>
                    <option value="USA" <% if(rs.getString("country").equals("USA")) out.print("selected"); %>>USA</option>
                    <option value="Canada" <% if(rs.getString("country").equals("Canada")) out.print("selected"); %>>Canada</option>
                    <option value="India" <% if(rs.getString("country").equals("India")) out.print("selected"); %>>India</option>
                 </select>
                
                <label for="state">State:</label>
                <select id="state" name="state" onchange="populateCities()" required>
                    <option value="">Select State</option>
                    <option value="<%= rs.getString("state") %>" selected><%= rs.getString("state") %></option>
                </select>
                
                <label for="city">City:</label>
                <select id="city" name="city" required>
                    <option value="">Select City</option>
                    <option value="<%= rs.getString("city") %>" selected><%= rs.getString("city") %></option>
                </select>
            
            <label for="destination">Destination:</label>
            <select id="destination" name="destination" required>
                <option disabled>-select-</option>
                <option value="Sydney" <% if(rs.getString("dcity") != null && rs.getString("dcity").equals("Sydney")) out.print("selected"); %>>Sydney</option>
                <option value="London" <% if(rs.getString("dcity") != null && rs.getString("dcity").equals("London")) out.print("selected"); %>>London</option>
                <option value="Bali" <% if(rs.getString("dcity") != null && rs.getString("dcity").equals("Bali")) out.print("selected"); %>>Bali</option>
                <option value="Mumbai" <% if(rs.getString("dcity") != null && rs.getString("dcity").equals("Mumbai")) out.print("selected"); %>>Mumbai</option>
                <option value="Hongkong" <% if(rs.getString("dcity") != null && rs.getString("dcity").equals("Hongkong")) out.print("selected"); %>>Hongkong</option>
            </select>

            <label for="transportationType">Transportation Type:</label>
            <select id="transportationType" name="transportationType" required>
                <option disabled selected>-select-</option>
                <option value="Ship" <% if(rs.getString("transport").equals("Ship")) out.print("selected"); %>>Ship</option>
                <option value="Airplane" <% if(rs.getString("transport").equals("Airplane")) out.print("selected"); %>>Airplane</option>
                <option value="Private Jet" <% if(rs.getString("transport").equals("Private Jet")) out.print("selected"); %>>Private Jet</option>
                <option value="Bus" <% if(rs.getString("transport").equals("Bus")) out.print("selected"); %>>Bus</option>
            </select>

            <label for="accommodationType">Accommodation Type:</label>
            <select id="accommodationType" name="accommodationType" required>
                <option disabled selected>-select-</option>
                <option value="Hotel" <% if(rs.getString("accomodation").equals("Hotel")) out.print("selected"); %>>Hotel</option>
                <option value="Villa" <% if(rs.getString("accomodation").equals("Villa")) out.print("selected"); %>>Villa</option>
                <option value="Apartment" <% if(rs.getString("accomodation").equals("Apartment")) out.print("selected"); %>>Apartment</option>
                <option value="Hostel" <% if(rs.getString("accomodation").equals("Hostel")) out.print("selected"); %>>Hostel</option>
            </select>
            
            <input type="submit" value="Update">
            <%
                }
                con.close();
            } catch (Exception e) {
                out.println(e);
            }
            %>
        </form>
        
    </div>
    <a href="index.jsp">Back to List</a>
</div>

<script type="text/javascript" src="Edit.js"></script>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
</body>
</html>  