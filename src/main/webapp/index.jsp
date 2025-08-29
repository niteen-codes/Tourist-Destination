<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="TouristDestination.util.DatabaseConfig" %>
<%
    // Initialize variables at the top to avoid compilation errors
    int totalCount = 0;
    int todayCount = 0;
    
    // Quick database check to get counts for header
    try {
        DatabaseConfig dbConfig = DatabaseConfig.getInstance();
        Connection headerCon = dbConfig.getConnection();
        
        if (headerCon != null && !headerCon.isClosed()) {
            Statement countStmt = headerCon.createStatement();
            
            // Get total count
            ResultSet countRs = countStmt.executeQuery("SELECT COUNT(*) as total FROM booking");
            if (countRs.next()) {
                totalCount = countRs.getInt("total");
            }
            countRs.close();
            
            // Get today's count
            ResultSet todayRs = countStmt.executeQuery("SELECT COUNT(*) as today FROM booking WHERE DATE(DOJ) = CURDATE()");
            if (todayRs.next()) {
                todayCount = todayRs.getInt("today");
            }
            todayRs.close();
            countStmt.close();
            headerCon.close();
        }
    } catch (Exception e) {
        // Silently handle header count errors, defaults will be used
        totalCount = 0;
        todayCount = 0;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tourist Management Dashboard - TouristDestination</title>
    <link rel="stylesheet" href="css/premium-style.css">
    <link rel="stylesheet" href="css/animations.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Premium Data Table Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            min-height: 100vh;
            color: #1e293b;
        }
        
        /* Dashboard Container */
        .dashboard-container {
            max-width: 1600px;
            margin: 0 auto;
            padding: 2rem;
        }
        
        /* Header Section */
        .dashboard-header {
            background: white;
            border-radius: 20px;
            padding: 2.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 1rem;
        }
        
        .header-title {
            font-size: 2.5rem;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        
        .header-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.5rem;
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
            animation: float 3s ease-in-out infinite;
        }
        
        .header-stats {
            display: flex;
            gap: 2rem;
        }
        
        .stat-item {
            text-align: center;
        }
        
        .stat-number {
            font-size: 2rem;
            font-weight: 700;
            color: #667eea;
            display: block;
        }
        
        .stat-label {
            color: #64748b;
            font-size: 0.9rem;
        }
        
        /* Search and Filter Section */
        .search-section {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .search-grid {
            display: grid;
            grid-template-columns: 2fr 1fr auto;
            gap: 1.5rem;
            align-items: end;
        }
        
        .search-group {
            display: flex;
            flex-direction: column;
        }
        
        .search-label {
            font-weight: 600;
            color: #374151;
            margin-bottom: 0.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .search-input {
            padding: 1rem;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 1rem;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s ease;
            background: white;
        }
        
        .search-input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            transform: translateY(-2px);
        }
        
        .search-button {
            padding: 1rem 2rem;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            border-radius: 12px;
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
        }
        
        .search-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
        }
        
        /* Data Table Container */
        .table-container {
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
        }
        
        .table-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
        
        .table-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: #1e293b;
        }
        
        .table-actions {
            display: flex;
            gap: 1rem;
        }
        
        .action-button {
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 10px;
            font-family: 'Poppins', sans-serif;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .btn-export {
            background: rgba(34, 197, 94, 0.1);
            color: #22c55e;
            border: 2px solid rgba(34, 197, 94, 0.2);
        }
        
        .btn-export:hover {
            background: rgba(34, 197, 94, 0.2);
            transform: translateY(-2px);
        }
        
        /* Premium Table */
        .premium-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            overflow: hidden;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        }
        
        .premium-table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        
        .premium-table th {
            padding: 1.25rem 1rem;
            color: white;
            font-weight: 600;
            text-align: left;
            font-size: 0.9rem;
            position: relative;
        }
        
        .premium-table th:first-child {
            border-top-left-radius: 12px;
        }
        
        .premium-table th:last-child {
            border-top-right-radius: 12px;
        }
        
        .premium-table tbody tr {
            background: white;
            transition: all 0.3s ease;
            animation: fadeInUp 0.5s ease-out;
        }
        
        .premium-table tbody tr:hover {
            background: rgba(102, 126, 234, 0.05);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.1);
        }
        
        .premium-table tbody tr:nth-child(even) {
            background: rgba(248, 250, 252, 0.8);
        }
        
        .premium-table tbody tr:nth-child(even):hover {
            background: rgba(102, 126, 234, 0.05);
        }
        
        .premium-table td {
            padding: 1.25rem 1rem;
            border-bottom: 1px solid rgba(226, 232, 240, 0.8);
            font-size: 0.9rem;
            color: #64748b;
        }
        
        /* Action Links */
        .action-link {
            display: inline-flex;
            align-items: center;
            gap: 0.375rem;
            padding: 0.5rem 1rem;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 500;
            font-size: 0.875rem;
            transition: all 0.3s ease;
            margin-right: 0.5rem;
        }
        
        .action-edit {
            background: rgba(59, 130, 246, 0.1);
            color: #3b82f6;
            border: 1px solid rgba(59, 130, 246, 0.2);
        }
        
        .action-edit:hover {
            background: rgba(59, 130, 246, 0.2);
            transform: translateY(-1px);
        }
        
        .action-delete {
            background: rgba(239, 68, 68, 0.1);
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.2);
        }
        
        .action-delete:hover {
            background: rgba(239, 68, 68, 0.2);
            transform: translateY(-1px);
        }
        
        /* Loading and Empty States */
        .loading-state, .empty-state {
            text-align: center;
            padding: 4rem 2rem;
            color: #64748b;
        }
        
        .loading-spinner {
            width: 50px;
            height: 50px;
            border: 4px solid #e5e7eb;
            border-top: 4px solid #667eea;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 1rem;
        }
        
        .empty-icon {
            font-size: 4rem;
            color: #cbd5e1;
            margin-bottom: 1rem;
        }
        
        /* Responsive Design */
        @media (max-width: 1200px) {
            .dashboard-container {
                padding: 1rem;
            }
            
            .search-grid {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
            
            .premium-table {
                font-size: 0.8rem;
            }
            
            .premium-table th,
            .premium-table td {
                padding: 0.75rem 0.5rem;
            }
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                text-align: center;
            }
            
            .header-stats {
                justify-content: center;
            }
            
            .table-header {
                flex-direction: column;
                gap: 1rem;
            }
            
            .premium-table {
                overflow-x: auto;
                display: block;
                white-space: nowrap;
            }
            
            .premium-table thead,
            .premium-table tbody,
            .premium-table tr {
                display: table;
                width: 100%;
                table-layout: fixed;
            }
        }
        
        /* Animations */
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* Alert Styles */
        .alert {
            padding: 1.5rem;
            border-radius: 12px;
            margin: 2rem 0;
            display: flex;
            align-items: center;
            gap: 1rem;
            font-weight: 500;
            animation: fadeInUp 0.5s ease-out;
        }
        
        .alert-error {
            background: rgba(239, 68, 68, 0.1);
            color: #dc2626;
            border: 1px solid rgba(239, 68, 68, 0.2);
        }
        
        .alert-success {
            background: rgba(34, 197, 94, 0.1);
            color: #16a34a;
            border: 1px solid rgba(34, 197, 94, 0.2);
        }
        
        .alert i {
            font-size: 1.25rem;
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <!-- Dashboard Header -->
        <div class="dashboard-header">
            <div class="header-content">
                <div>
                    <h1 class="header-title">
                        <div class="header-icon">
                            <i class="fas fa-users"></i>
                        </div>
                        Tourist Management Dashboard
                    </h1>
                </div>
                <div class="header-stats">
                    <div class="stat-item">
                        <span class="stat-number" id="totalBookings" data-count="<%= totalCount %>">0</span>
                        <span class="stat-label">Total Bookings</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number" id="activeBookings" data-count="<%= todayCount %>">0</span>
                        <span class="stat-label">Active Today</span>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Search Section -->
        <div class="search-section">
            <form method="get" action="" class="search-form">
                <div class="search-grid">
                    <div class="search-group">
                        <label class="search-label">
                            <i class="fas fa-search"></i>
                            Search by Mobile Number
                        </label>
                        <input type="text" 
                               name="searchId" 
                               class="search-input" 
                               placeholder="Enter mobile number to search..."
                               value="<%= request.getParameter("searchId") != null ? request.getParameter("searchId") : "" %>">
                    </div>
                    <div class="search-group">
                        <label class="search-label">
                            <i class="fas fa-filter"></i>
                            Filter Options
                        </label>
                        <select class="search-input" name="filterBy">
                            <option value="">All Bookings</option>
                            <option value="today">Today's Bookings</option>
                            <option value="upcoming">Upcoming</option>
                            <option value="past">Past Bookings</option>
                        </select>
                    </div>
                    <button type="submit" class="search-button">
                        <i class="fas fa-search"></i>
                        Search
                    </button>
                </div>
            </form>
        </div>
        
        <!-- Data Table -->
        <div class="table-container">
            <div class="table-header">
                <h2 class="table-title">
                    <i class="fas fa-table"></i>
                    Booking Records
                </h2>
                <div class="table-actions">
                    <button class="action-button btn-export" onclick="exportData()">
                        <i class="fas fa-download"></i>
                        Export
                    </button>
                </div>
            </div>
            
            <%
                boolean hasResults = false;
                Connection con = null;
                
                try {
                    DatabaseConfig dbConfig = DatabaseConfig.getInstance();
                    con = dbConfig.getConnection();
                    
                    if (con != null && !con.isClosed()) {
                        
                        Statement stmt = con.createStatement();
                        String searchId = request.getParameter("searchId");
                        PreparedStatement pstmt;
                        ResultSet rs;
                        
                        if (searchId != null && !searchId.trim().isEmpty()) {
                            String query = "SELECT * FROM booking WHERE mobile LIKE ? ORDER BY bookingid DESC";
                            pstmt = con.prepareStatement(query);
                            pstmt.setString(1, searchId.trim() + "%");
                            rs = pstmt.executeQuery();
                        } else {
                            String query = "SELECT * FROM booking ORDER BY bookingid DESC";
                            pstmt = con.prepareStatement(query);
                            rs = pstmt.executeQuery();
                        }
            %>
            
            <div class="table-wrapper">
                <table class="premium-table" id="dataTable">
                    <thead>
                        <tr>
                            <th><i class="fas fa-hashtag"></i> Booking ID</th>
                            <th><i class="fas fa-user"></i> Name</th>
                            <th><i class="fas fa-calendar"></i> Journey Date</th>
                            <th><i class="fas fa-venus-mars"></i> Gender</th>
                            <th><i class="fas fa-mobile-alt"></i> Mobile</th>
                            <th><i class="fas fa-envelope"></i> Email</th>
                            <th><i class="fas fa-map-marker-alt"></i> Address</th>
                            <th><i class="fas fa-route"></i> Route</th>
                            <th><i class="fas fa-plane"></i> Transport</th>
                            <th><i class="fas fa-bed"></i> Stay</th>
                            <th><i class="fas fa-cogs"></i> Actions</th>
                        </tr>
                    </thead>
                    <tbody id="tableBody">
                        <%
                            while (rs.next()) {
                                hasResults = true;
                        %>
                        <tr class="table-row">
                            <td><strong>#<%= rs.getString("bookingid") %></strong></td>
                            <td>
                                <div style="display: flex; flex-direction: column;">
                                    <span style="font-weight: 600; color: #1e293b;"><%= rs.getString("firstname") %> <%= rs.getString("lastname") %></span>
                                </div>
                            </td>
                            <td>
                                <span style="background: rgba(102, 126, 234, 0.1); color: #667eea; padding: 0.25rem 0.5rem; border-radius: 6px; font-size: 0.8rem;">
                                    <i class="fas fa-calendar-day"></i> <%= rs.getString("DOJ") %>
                                </span>
                            </td>
                            <td><%= rs.getString("gender") %></td>
                            <td>
                                <a href="tel:<%= rs.getString("mobile") %>" style="color: #667eea; text-decoration: none;">
                                    <i class="fas fa-phone"></i> <%= rs.getString("mobile") %>
                                </a>
                            </td>
                            <td>
                                <a href="mailto:<%= rs.getString("email") %>" style="color: #667eea; text-decoration: none;">
                                    <i class="fas fa-envelope"></i> <%= rs.getString("email") %>
                                </a>
                            </td>
                            <td title="<%= rs.getString("address") %>">
                                <%= rs.getString("address").length() > 30 ? rs.getString("address").substring(0, 30) + "..." : rs.getString("address") %>
                            </td>
                            <td>
                                <div style="font-size: 0.8rem; color: #64748b;">
                                    <div><i class="fas fa-map-marker-alt"></i> <%= rs.getString("city") %>, <%= rs.getString("country") %></div>
                                    <div style="margin-top: 0.25rem;"><i class="fas fa-arrow-right"></i> <%= rs.getString("dcity") %>, <%= rs.getString("dcountry") %></div>
                                </div>
                            </td>
                            <td>
                                <span style="background: rgba(34, 197, 94, 0.1); color: #22c55e; padding: 0.25rem 0.5rem; border-radius: 6px; font-size: 0.8rem;">
                                    <i class="fas fa-<%= rs.getString("transport").toLowerCase().contains("plane") ? "plane" : rs.getString("transport").toLowerCase().contains("ship") ? "ship" : rs.getString("transport").toLowerCase().contains("bus") ? "bus" : "car" %>"></i>
                                    <%= rs.getString("transport") %>
                                </span>
                            </td>
                            <td>
                                <span style="background: rgba(168, 85, 247, 0.1); color: #a855f7; padding: 0.25rem 0.5rem; border-radius: 6px; font-size: 0.8rem;">
                                    <i class="fas fa-<%= rs.getString("accomodation").toLowerCase().contains("hotel") ? "hotel" : rs.getString("accomodation").toLowerCase().contains("villa") ? "home" : "building" %>"></i>
                                    <%= rs.getString("accomodation") %>
                                </span>
                            </td>
                            <td>
                                <div style="display: flex; gap: 0.25rem; flex-wrap: wrap;">
                                    <a href="edit.jsp?bookingid=<%= rs.getString("bookingid") %>" class="action-link action-edit" title="Edit Booking">
                                        <i class="fas fa-edit"></i>
                                        Edit
                                    </a>
                                    <a href="delete.jsp?bookingid=<%= rs.getString("bookingid") %>" 
                                       class="action-link action-delete" 
                                       title="Delete Booking"
                                       onclick="return confirm('Are you sure you want to delete this booking?')">
                                        <i class="fas fa-trash"></i>
                                        Delete
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
                
                <%
                    if (!hasResults) {
                %>
                <div class="empty-state">
                    <div class="empty-icon">
                        <i class="fas fa-search"></i>
                    </div>
                    <h3>No bookings found</h3>
                    <p>Try adjusting your search criteria or check back later.</p>
                </div>
                <%
                    }
                %>
            </div>
            
            <%
                    }
                } catch (SQLException e) {
                    out.println("<div class='alert alert-error'><i class='fas fa-exclamation-triangle'></i> Database connection error: " + e.getMessage() + "</div>");
                    e.printStackTrace();
                } catch (Exception e) {
                    out.println("<div class='alert alert-error'><i class='fas fa-exclamation-triangle'></i> Error loading data: " + e.getMessage() + "</div>");
                    e.printStackTrace();
                } finally {
                    // Close database connection
                    try {
                        if (con != null && !con.isClosed()) {
                            con.close();
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                    }
                }
            %>
        </div>
    </div>
    
    <script>
    // Initialize dashboard
    document.addEventListener('DOMContentLoaded', function() {
        // Animate counters
        const totalBookingsEl = document.getElementById('totalBookings');
        const activeBookingsEl = document.getElementById('activeBookings');
        const totalBookings = parseInt(totalBookingsEl.getAttribute('data-count')) || 0;
        const activeBookings = parseInt(activeBookingsEl.getAttribute('data-count')) || 0;
        animateCounter('totalBookings', totalBookings);
        animateCounter('activeBookings', activeBookings);
        
        // Setup table interactions
        setupTableFeatures();
        
        // Setup search enhancements
        setupSearchFeatures();
    });
    
    function animateCounter(elementId, targetValue) {
        const element = document.getElementById(elementId);
        let currentValue = 0;
        const increment = targetValue / 50;
        
        const timer = setInterval(() => {
            currentValue += increment;
            if (currentValue >= targetValue) {
                currentValue = targetValue;
                clearInterval(timer);
            }
            element.textContent = Math.floor(currentValue);
        }, 30);
    }
    
    function setupTableFeatures() {
        // Add hover effects to table rows
        const rows = document.querySelectorAll('.table-row');
        rows.forEach((row, index) => {
            row.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-2px)';
            });
            
            row.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
            
            // Stagger animation delays
            row.style.animationDelay = (index * 0.1) + 's';
            row.style.animation = 'fadeInUp 0.6s ease-out ' + (index * 0.1) + 's both';
        });
    }
    
    function setupSearchFeatures() {
        const searchInput = document.querySelector('input[name="searchId"]');
        
        // Real-time search feedback
        searchInput.addEventListener('input', function() {
            const value = this.value;
            if (value.length > 0) {
                this.style.borderColor = '#667eea';
                this.style.backgroundColor = 'rgba(102, 126, 234, 0.05)';
            } else {
                this.style.borderColor = '#e5e7eb';
                this.style.backgroundColor = 'white';
            }
        });
        
        // Enhanced search on Enter key
        searchInput.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                this.closest('form').submit();
            }
        });
    }
    
    function exportData() {
        // Simple CSV export functionality
        const table = document.getElementById('dataTable');
        let csv = [];
        const rows = table.querySelectorAll('tr');
        
        for (let i = 0; i < rows.length; i++) {
            const row = [], cols = rows[i].querySelectorAll('td, th');
            
            for (let j = 0; j < cols.length - 1; j++) { // Exclude actions column
                let cellData = cols[j].innerText.replace(/,/g, ';');
                row.push('"' + cellData + '"');
            }
            
            csv.push(row.join(','));
        }
        
        // Download CSV
        const csvFile = new Blob([csv.join('\n')], {type: 'text/csv'});
        const downloadLink = document.createElement('a');
        downloadLink.download = 'tourist_bookings_' + new Date().toISOString().split('T')[0] + '.csv';
        downloadLink.href = window.URL.createObjectURL(csvFile);
        downloadLink.style.display = 'none';
        document.body.appendChild(downloadLink);
        downloadLink.click();
        document.body.removeChild(downloadLink);
        
        // Show success message
        showNotification('Data exported successfully!', 'success');
    }
    
    function showNotification(message, type) {
        const notification = document.createElement('div');
        notification.className = `notification notification-${type}`;
        notification.innerHTML = `
            <i class="fas fa-${type == 'success' ? 'check-circle' : 'exclamation-circle'}"></i>
            <span>${message}</span>
        `;
        
        document.body.appendChild(notification);
        
        // Auto remove after 3 seconds
        setTimeout(() => {
            notification.style.animation = 'slideOutRight 0.4s ease-out';
            setTimeout(() => {
                document.body.removeChild(notification);
            }, 400);
        }, 3000);
    }
    
    // Add notification styles dynamically
    const notificationStyles = document.createElement('style');
    notificationStyles.textContent = `
        .notification {
            position: fixed;
            top: 20px;
            right: 20px;
            padding: 1rem 1.5rem;
            border-radius: 12px;
            color: white;
            font-weight: 600;
            z-index: 9999;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            animation: slideInRight 0.4s ease-out;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }
        
        .notification-success {
            background: linear-gradient(135deg, #22c55e, #16a34a);
        }
        
        .notification-error {
            background: linear-gradient(135deg, #ef4444, #dc2626);
        }
        
        @keyframes slideInRight {
            from {
                opacity: 0;
                transform: translateX(100%);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }
        
        @keyframes slideOutRight {
            from {
                opacity: 1;
                transform: translateX(0);
            }
            to {
                opacity: 0;
                transform: translateX(100%);
            }
        }
    `;
    document.head.appendChild(notificationStyles);
    </script>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
</body>
</html>
