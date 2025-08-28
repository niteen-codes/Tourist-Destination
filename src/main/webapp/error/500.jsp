<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Service Temporarily Unavailable - TouristDestination</title>
    <link rel="stylesheet" href="../css/premium-style.css">
    <link rel="stylesheet" href="../css/animations.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a24 50%, #fc466b 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #333;
            position: relative;
            overflow: hidden;
            padding: 2rem;
        }

        /* Animated background elements */
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 20% 80%, 
                rgba(255, 107, 107, 0.3) 0%, 
                transparent 50%),
                radial-gradient(circle at 80% 20%, 
                rgba(238, 90, 36, 0.3) 0%, 
                transparent 50%),
                radial-gradient(circle at 40% 40%, 
                rgba(252, 70, 107, 0.2) 0%, 
                transparent 50%);
            pointer-events: none;
        }

        .error-particles {
            position: absolute;
            width: 100%;
            height: 100%;
            overflow: hidden;
            pointer-events: none;
        }

        .particle {
            position: absolute;
            width: 4px;
            height: 4px;
            background: rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            animation: particleFloat 6s ease-in-out infinite;
        }

        .particle:nth-child(1) {
            top: 20%;
            left: 10%;
            animation-delay: 0s;
        }

        .particle:nth-child(2) {
            top: 40%;
            left: 80%;
            animation-delay: -1.5s;
        }

        .particle:nth-child(3) {
            top: 70%;
            left: 30%;
            animation-delay: -3s;
        }

        .particle:nth-child(4) {
            top: 60%;
            left: 70%;
            animation-delay: -4.5s;
        }

        .particle:nth-child(5) {
            top: 30%;
            left: 50%;
            animation-delay: -2s;
        }
        
        .error-container {
            text-align: center;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            padding: 3rem 2.5rem;
            border-radius: 24px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
            max-width: 700px;
            width: 100%;
            animation: serverErrorSlide 1s ease-out;
            border: 1px solid rgba(255, 255, 255, 0.2);
            position: relative;
            z-index: 10;
        }

        .error-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(135deg, 
                rgba(255, 107, 107, 0.05) 0%, 
                transparent 50%);
            border-radius: 24px;
            pointer-events: none;
        }
        
        .server-status {
            position: relative;
            margin-bottom: 2rem;
        }

        .server-icon {
            font-size: 5rem;
            color: #ff6b6b;
            margin-bottom: 1rem;
            animation: serverPulse 2s ease-in-out infinite;
            position: relative;
        }

        .server-icon::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 100%;
            height: 100%;
            background: rgba(255, 107, 107, 0.2);
            border-radius: 50%;
            transform: translate(-50%, -50%);
            animation: serverRipple 2s ease-out infinite;
        }
        
        .error-code {
            font-size: 8rem;
            font-weight: 800;
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            margin: 0;
            text-shadow: 0 5px 15px rgba(255, 107, 107, 0.2);
            animation: codeFlicker 3s ease-in-out infinite;
            line-height: 1;
        }
        
        .error-message {
            font-size: 1.75rem;
            margin: 1.5rem 0;
            color: #ff6b6b;
            font-weight: 600;
        }
        
        .error-description {
            font-size: 1.1rem;
            margin-bottom: 2rem;
            color: #64748b;
            line-height: 1.6;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }

        .status-indicators {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin: 2rem 0;
        }

        .status-item {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            padding: 1rem;
            border-radius: 12px;
            border-left: 4px solid #ff6b6b;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .status-item i {
            color: #ff6b6b;
            font-size: 1.2rem;
        }

        .status-text {
            font-size: 0.9rem;
            color: #495057;
            font-weight: 500;
        }
        
        .error-details {
            background: linear-gradient(135deg, #fff5f5 0%, #fed7d7 100%);
            border: 2px solid #feb2b2;
            border-radius: 16px;
            padding: 1.5rem;
            margin: 2rem 0;
            font-family: 'Courier New', monospace;
            font-size: 0.85rem;
            color: #742a2a;
            text-align: left;
            max-height: 200px;
            overflow-y: auto;
            position: relative;
        }

        .error-details::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 100% 0%, 
                rgba(254, 178, 178, 0.3) 0%, 
                transparent 50%);
            pointer-events: none;
            border-radius: 16px;
        }

        .error-details strong {
            color: #9b2c2c;
            display: block;
            margin-bottom: 0.5rem;
            position: relative;
            z-index: 2;
        }

        .error-details pre {
            position: relative;
            z-index: 2;
            white-space: pre-wrap;
            word-wrap: break-word;
        }
        
        .action-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
            margin: 2rem 0;
        }
        
        .btn {
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            padding: 1rem 2rem;
            border: none;
            border-radius: 16px;
            font-weight: 600;
            font-size: 1rem;
            text-decoration: none;
            transition: all 0.3s ease;
            cursor: pointer;
            position: relative;
            overflow: hidden;
            font-family: 'Poppins', sans-serif;
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, 
                transparent, 
                rgba(255, 255, 255, 0.3), 
                transparent);
            transition: left 0.5s ease;
        }

        .btn:hover::before {
            left: 100%;
        }

        .btn-primary {
            background: linear-gradient(135deg, #ff6b6b, #ee5a24);
            color: white;
            box-shadow: 0 8px 25px rgba(255, 107, 107, 0.3);
        }
        
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(255, 107, 107, 0.4);
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            color: white;
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
        }
        
        .btn-secondary:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(79, 172, 254, 0.4);
        }

        .refresh-btn {
            background: linear-gradient(135deg, #22c55e, #16a34a);
            color: white;
            box-shadow: 0 8px 25px rgba(34, 197, 94, 0.3);
        }

        .refresh-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(34, 197, 94, 0.4);
        }

        .support-notice {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            border-radius: 12px;
            padding: 1.5rem;
            border-top: 3px solid #ff6b6b;
            position: relative;
            margin-top: 2rem;
        }

        .support-notice::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 0% 100%, 
                rgba(255, 107, 107, 0.05) 0%, 
                transparent 50%);
            border-radius: 12px;
            pointer-events: none;
        }

        .support-notice p {
            color: #475569;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            font-weight: 500;
            position: relative;
            z-index: 2;
        }

        .support-notice i {
            color: #ff6b6b;
            animation: supportBlink 2s ease-in-out infinite;
        }
        
        /* Animations */
        @keyframes serverErrorSlide {
            from {
                opacity: 0;
                transform: translateY(60px) scale(0.9);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        @keyframes particleFloat {
            0%, 100% {
                transform: translateY(0) translateX(0);
                opacity: 0.3;
            }
            50% {
                transform: translateY(-50px) translateX(20px);
                opacity: 0.8;
            }
        }

        @keyframes serverPulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.1);
            }
        }

        @keyframes serverRipple {
            0% {
                transform: translate(-50%, -50%) scale(1);
                opacity: 0.3;
            }
            70% {
                transform: translate(-50%, -50%) scale(1.8);
                opacity: 0;
            }
            100% {
                transform: translate(-50%, -50%) scale(1.8);
                opacity: 0;
            }
        }

        @keyframes codeFlicker {
            0%, 100% {
                opacity: 1;
            }
            50% {
                opacity: 0.8;
            }
        }

        @keyframes supportBlink {
            0%, 100% {
                opacity: 1;
            }
            50% {
                opacity: 0.6;
            }
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            body {
                padding: 1rem;
            }
            
            .error-container {
                padding: 2rem 1.5rem;
            }
            
            .error-code {
                font-size: 6rem;
            }
            
            .error-message {
                font-size: 1.5rem;
            }
            
            .server-icon {
                font-size: 4rem;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                justify-content: center;
            }

            .status-indicators {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Error particles -->
    <div class="error-particles">
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
        <div class="particle"></div>
    </div>

    <div class="error-container">
        <div class="server-status">
            <div class="server-icon">
                <i class="fas fa-server"></i>
            </div>
        </div>
        
        <div class="error-code">500</div>
        <div class="error-message">Server Under Maintenance</div>
        <div class="error-description">
            We're experiencing technical difficulties on our end. Our engineering team 
            has been automatically notified and is working diligently to restore full service.
        </div>

        <div class="status-indicators">
            <div class="status-item">
                <i class="fas fa-tools"></i>
                <span class="status-text">System maintenance in progress</span>
            </div>
            <div class="status-item">
                <i class="fas fa-clock"></i>
                <span class="status-text">Estimated resolution: 15 minutes</span>
            </div>
            <div class="status-item">
                <i class="fas fa-shield-alt"></i>
                <span class="status-text">Your data remains secure</span>
            </div>
        </div>
        
        <% if (request.getAttribute("javax.servlet.error.exception") != null) { %>
        <div class="error-details">
            <strong><i class="fas fa-code"></i> Technical Details:</strong>
            <pre><%= request.getAttribute("javax.servlet.error.exception") %></pre>
        </div>
        <% } %>
        
        <div class="action-buttons">
            <a href="<%= request.getContextPath() %>/HomePage.jsp" class="btn btn-primary">
                <i class="fas fa-home"></i> Return Home
            </a>
            <a href="javascript:window.location.reload();" class="btn refresh-btn">
                <i class="fas fa-sync-alt"></i> Try Again
            </a>
            <a href="<%= request.getContextPath() %>/Contact.jsp" class="btn btn-secondary">
                <i class="fas fa-headset"></i> Contact Support
            </a>
        </div>

        <div class="support-notice">
            <p>
                <i class="fas fa-info-circle"></i>
                Our technical team has been notified and is working on a solution. 
                We apologize for any inconvenience.
            </p>
        </div>
    </div>

    <script>
        // Auto-refresh every 30 seconds
        let refreshTimer;
        
        function startAutoRefresh() {
            refreshTimer = setTimeout(() => {
                window.location.reload();
            }, 30000);
        }
        
        // Add click handler to stop auto-refresh if user interacts
        document.addEventListener('click', function() {
            if (refreshTimer) {
                clearTimeout(refreshTimer);
            }
        });
        
        // Start auto-refresh
        startAutoRefresh();
        
        // Add subtle animation to error code
        document.addEventListener('DOMContentLoaded', function() {
            const errorCode = document.querySelector('.error-code');
            setInterval(() => {
                errorCode.style.textShadow = `0 5px 15px rgba(255, 107, 107, ${Math.random() * 0.5 + 0.2})`;
            }, 2000);
        });
    </script>
</body>
</html>