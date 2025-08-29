<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - TouristDestination</title>
    <link rel="stylesheet" href="css/premium-style.css">
    <link rel="stylesheet" href="css/animations.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Responsive Admin Dashboard Styles */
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
        
        /* Responsive Dashboard Container */
        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: clamp(1rem, 4vw, 2rem);
        }
        
        @media (max-width: 768px) {
            .dashboard-container {
                padding: 1rem;
            }
        }
        
        @media (max-width: 480px) {
            .dashboard-container {
                padding: 0.5rem;
            }
        }
        
        /* Responsive Dashboard Header */
        .dashboard-header {
            background: white;
            border-radius: clamp(16px, 3vw, 20px);
            padding: clamp(1.5rem, 4vw, 2.5rem);
            margin-bottom: clamp(1rem, 3vw, 2rem);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: clamp(0.5rem, 2vw, 1rem);
        }
        
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                text-align: center;
                gap: 1rem;
            }
        }
        
        .header-title {
            font-size: clamp(1.8rem, 4vw, 2.5rem);
            font-weight: 700;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            display: flex;
            align-items: center;
            gap: clamp(0.5rem, 2vw, 1rem);
            line-height: 1.2;
        }
        
        @media (max-width: 768px) {
            .header-title {
                flex-direction: column;
                gap: 0.5rem;
            }
        }
        
        .header-icon {
            width: clamp(50px, 8vw, 60px);
            height: clamp(50px, 8vw, 60px);
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: clamp(12px, 2vw, 16px);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: clamp(1.2rem, 3vw, 1.5rem);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
            animation: float 3s ease-in-out infinite;
        }
        
        /* Responsive Admin Stats */
        .admin-stats {
            background: white;
            border-radius: clamp(16px, 3vw, 20px);
            padding: clamp(1.5rem, 4vw, 2rem);
            margin-bottom: clamp(1rem, 3vw, 2rem);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }
        
        .admin-stats h2 {
            margin-bottom: clamp(1rem, 3vw, 1.5rem);
            color: #1e293b;
            font-size: clamp(1.2rem, 3vw, 1.5rem);
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: clamp(1rem, 3vw, 2rem);
        }
        
        @media (max-width: 768px) {
            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
                gap: 1rem;
            }
        }
        
        @media (max-width: 480px) {
            .stats-grid {
                grid-template-columns: 1fr;
                gap: 0.8rem;
            }
        }
        
        .stat-item {
            text-align: center;
            padding: clamp(1rem, 3vw, 1.5rem);
            background: rgba(102, 126, 234, 0.05);
            border-radius: clamp(10px, 2vw, 12px);
            transition: all 0.3s ease;
        }
        
        .stat-item:hover {
            transform: translateY(-2px);
            background: rgba(102, 126, 234, 0.1);
        }
        
        @media (hover: none) {
            .stat-item:hover {
                transform: none;
            }
        }
        
        .stat-number {
            font-size: clamp(1.5rem, 4vw, 2rem);
            font-weight: 700;
            color: #667eea;
            display: block;
            margin-bottom: 0.5rem;
        }
        
        .stat-label {
            color: #64748b;
            font-size: clamp(0.8rem, 2vw, 0.9rem);
            font-weight: 500;
        }
        
        /* Responsive Dashboard Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: clamp(1rem, 3vw, 2rem);
            margin-top: clamp(1rem, 3vw, 2rem);
        }
        
        @media (max-width: 768px) {
            .dashboard-grid {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
        }
        
        @media (max-width: 480px) {
            .dashboard-grid {
                gap: 0.8rem;
            }
        }
        
        /* Responsive Dashboard Cards */
        .dashboard-card {
            background: white;
            border-radius: clamp(16px, 3vw, 20px);
            padding: clamp(1.5rem, 4vw, 2rem);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
        }
        
        @media (hover: none) {
            .dashboard-card:hover {
                transform: none;
            }
            
            .dashboard-card:active {
                transform: scale(0.98);
            }
        }
        
        .card-header {
            display: flex;
            align-items: center;
            gap: clamp(0.8rem, 2vw, 1rem);
            margin-bottom: clamp(1rem, 3vw, 1.5rem);
        }
        
        .card-icon {
            width: clamp(40px, 8vw, 50px);
            height: clamp(40px, 8vw, 50px);
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: clamp(10px, 2vw, 12px);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: clamp(1rem, 2vw, 1.25rem);
            flex-shrink: 0;
        }
        
        .card-title {
            font-size: clamp(1.1rem, 2.5vw, 1.25rem);
            font-weight: 600;
            color: #1e293b;
            line-height: 1.3;
        }
        
        .card-description {
            color: #64748b;
            margin-bottom: clamp(1rem, 3vw, 1.5rem);
            font-size: clamp(0.9rem, 2vw, 1rem);
            line-height: 1.5;
        }
        
        /* Responsive Card Actions */
        .card-action {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: clamp(0.6rem, 2vw, 0.75rem) clamp(1rem, 3vw, 1.5rem);
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            text-decoration: none;
            border-radius: clamp(10px, 2vw, 12px);
            font-weight: 600;
            font-size: clamp(0.8rem, 2vw, 0.9rem);
            transition: all 0.3s ease;
            min-height: 44px; /* Touch-friendly */
            justify-content: center;
        }
        
        .card-action:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
        }
        
        @media (hover: none) {
            .card-action:hover {
                transform: none;
            }
            
            .card-action:active {
                transform: scale(0.95);
            }
        }
        
        @media (max-width: 480px) {
            .card-action {
                width: 100%;
                text-align: center;
            }
        }
        
        /* Responsive Logout Button */
        .logout-btn {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            padding: clamp(0.6rem, 2vw, 0.75rem) clamp(1rem, 3vw, 1.5rem);
            border: none;
            border-radius: clamp(10px, 2vw, 12px);
            font-family: 'Poppins', sans-serif;
            font-weight: 600;
            font-size: clamp(0.8rem, 2vw, 0.9rem);
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            min-height: 44px; /* Touch-friendly */
        }
        
        .logout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(239, 68, 68, 0.3);
        }
        
        @media (hover: none) {
            .logout-btn:hover {
                transform: none;
            }
            
            .logout-btn:active {
                transform: scale(0.95);
            }
        }
        
        @media (max-width: 768px) {
            .logout-btn {
                width: 100%;
                justify-content: center;
            }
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
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        Admin Dashboard
                    </h1>
                </div>
                <div>
                    <a href="logout" class="logout-btn">
                        <i class="fas fa-sign-out-alt"></i>
                        Logout
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Admin Stats -->
        <div class="admin-stats">
            <h2 style="margin-bottom: 1.5rem; color: #1e293b;">
                <i class="fas fa-chart-bar"></i> System Overview
            </h2>
            <div class="stats-grid">
                <div class="stat-item">
                    <span class="stat-number">1</span>
                    <span class="stat-label">Registered Users</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">5</span>
                    <span class="stat-label">Destinations</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">0</span>
                    <span class="stat-label">Total Bookings</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">100%</span>
                    <span class="stat-label">System Uptime</span>
                </div>
            </div>
        </div>
        
        <!-- Dashboard Cards -->
        <div class="dashboard-grid">
            <div class="dashboard-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3 class="card-title">User Management</h3>
                </div>
                <p class="card-description">
                    Manage user accounts, view registration details, and handle user permissions.
                </p>
                <a href="test_connection.jsp" class="card-action">
                    <i class="fas fa-database"></i>
                    View Database Status
                </a>
            </div>
            
            <div class="dashboard-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-map-marked-alt"></i>
                    </div>
                    <h3 class="card-title">Destinations</h3>
                </div>
                <p class="card-description">
                    Add new destinations, update existing ones, and manage destination details.
                </p>
                <a href="HomePage.jsp" class="card-action">
                    <i class="fas fa-plus"></i>
                    Manage Destinations
                </a>
            </div>
            
            <div class="dashboard-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <h3 class="card-title">Bookings</h3>
                </div>
                <p class="card-description">
                    View and manage all tourist bookings, handle confirmations and cancellations.
                </p>
                <a href="index.jsp" class="card-action">
                    <i class="fas fa-list"></i>
                    View Bookings
                </a>
            </div>
            
            <div class="dashboard-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3 class="card-title">Analytics</h3>
                </div>
                <p class="card-description">
                    View system analytics, booking trends, and performance metrics.
                </p>
                <a href="test_connection.jsp" class="card-action">
                    <i class="fas fa-chart-bar"></i>
                    View Analytics
                </a>
            </div>
            
            <div class="dashboard-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-cog"></i>
                    </div>
                    <h3 class="card-title">System Settings</h3>
                </div>
                <p class="card-description">
                    Configure system settings, manage application preferences and security.
                </p>
                <a href="CA.jsp" class="card-action">
                    <i class="fas fa-tools"></i>
                    System Settings
                </a>
            </div>
            
            <div class="dashboard-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <h3 class="card-title">Communications</h3>
                </div>
                <p class="card-description">
                    Send notifications to users, manage email templates and communication logs.
                </p>
                <a href="Contact.jsp" class="card-action">
                    <i class="fas fa-paper-plane"></i>
                    Communications
                </a>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Add interactive animations
            const cards = document.querySelectorAll('.dashboard-card');
            
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
                card.style.animation = 'fadeInUp 0.6s ease-out forwards';
            });
        });
    </script>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
</body>
</html>