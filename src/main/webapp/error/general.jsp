<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Unexpected Error - TouristDestination</title>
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
            background: linear-gradient(135deg, #ffecd2 0%, #fcb69f 50%, #ff8a80 100%);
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
                rgba(255, 236, 210, 0.4) 0%, 
                transparent 50%),
                radial-gradient(circle at 80% 20%, 
                rgba(252, 182, 159, 0.4) 0%, 
                transparent 50%),
                radial-gradient(circle at 40% 40%, 
                rgba(255, 138, 128, 0.3) 0%, 
                transparent 50%);
            pointer-events: none;
        }

        .floating-elements {
            position: absolute;
            width: 100%;
            height: 100%;
            overflow: hidden;
            pointer-events: none;
        }

        .float-element {
            position: absolute;
            opacity: 0.1;
            color: white;
            animation: gentleFloat 8s ease-in-out infinite;
        }

        .float-element:nth-child(1) {
            top: 15%;
            left: 10%;
            font-size: 2rem;
            animation-delay: 0s;
        }

        .float-element:nth-child(2) {
            top: 70%;
            right: 15%;
            font-size: 1.8rem;
            animation-delay: -3s;
        }

        .float-element:nth-child(3) {
            bottom: 30%;
            left: 20%;
            font-size: 2.2rem;
            animation-delay: -6s;
        }

        .float-element:nth-child(4) {
            top: 40%;
            right: 30%;
            font-size: 1.5rem;
            animation-delay: -1.5s;
        }
        
        .error-container {
            text-align: center;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            padding: 3rem 2.5rem;
            border-radius: 24px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15);
            max-width: 700px;
            width: 100%;
            animation: errorAppear 1s ease-out;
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
                rgba(252, 182, 159, 0.05) 0%, 
                transparent 50%);
            border-radius: 24px;
            pointer-events: none;
        }
        
        .warning-display {
            position: relative;
            margin-bottom: 2rem;
        }

        .warning-icon {
            font-size: 5rem;
            color: #f39c12;
            margin-bottom: 1rem;
            animation: warningGlow 2s ease-in-out infinite alternate;
            position: relative;
        }

        .warning-icon::after {
            content: '';
            position: absolute;
            top: 50%;
            left: 50%;
            width: 120%;
            height: 120%;
            background: rgba(243, 156, 18, 0.2);
            border-radius: 50%;
            transform: translate(-50%, -50%);
            animation: warningPulse 2s ease-out infinite;
        }
        
        .error-title {
            font-size: 2.5rem;
            color: #e67e22;
            margin-bottom: 1rem;
            font-weight: 700;
            text-shadow: 0 2px 8px rgba(230, 126, 34, 0.2);
        }
        
        .error-description {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            color: #64748b;
            line-height: 1.6;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }

        .recovery-guide {
            background: linear-gradient(135deg, #fff7ed 0%, #fed7aa 100%);
            border: 2px solid #fb923c;
            border-radius: 16px;
            padding: 1.5rem;
            margin: 2rem 0;
            text-align: left;
            position: relative;
            overflow: hidden;
        }

        .recovery-guide::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 100% 0%, 
                rgba(251, 146, 60, 0.1) 0%, 
                transparent 50%);
            pointer-events: none;
        }

        .recovery-guide h4 {
            color: #c2410c;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-size: 1.1rem;
            font-weight: 600;
            position: relative;
            z-index: 2;
        }

        .recovery-guide h4 i {
            color: #ea580c;
            animation: rotateIcon 3s linear infinite;
        }

        .recovery-guide ul {
            color: #9a3412;
            margin: 0;
            padding-left: 1.5rem;
            position: relative;
            z-index: 2;
        }

        .recovery-guide li {
            margin: 0.75rem 0;
            font-weight: 500;
        }

        .recovery-guide li::marker {
            color: #ea580c;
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
        
        .home-button {
            background: linear-gradient(135deg, #e67e22, #d35400);
            color: white;
            box-shadow: 0 8px 25px rgba(230, 126, 34, 0.3);
        }
        
        .home-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(230, 126, 34, 0.4);
        }
        
        .refresh-button {
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            color: white;
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
        }
        
        .refresh-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(79, 172, 254, 0.4);
        }

        .support-button {
            background: linear-gradient(135deg, #8b5cf6, #7c3aed);
            color: white;
            box-shadow: 0 8px 25px rgba(139, 92, 246, 0.3);
        }

        .support-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(139, 92, 246, 0.4);
        }

        .timestamp-info {
            background: linear-gradient(135deg, #f1f5f9 0%, #cbd5e1 100%);
            border-radius: 12px;
            padding: 1rem;
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 500;
            border-left: 4px solid #e67e22;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            margin-top: 2rem;
            position: relative;
        }

        .timestamp-info::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 0% 50%, 
                rgba(230, 126, 34, 0.05) 0%, 
                transparent 50%);
            border-radius: 12px;
            pointer-events: none;
        }

        .timestamp-info i {
            color: #e67e22;
            animation: clockTick 1s ease-in-out infinite;
        }
        
        /* Animations */
        @keyframes errorAppear {
            from {
                opacity: 0;
                transform: translateY(60px) scale(0.9);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        @keyframes gentleFloat {
            0%, 100% {
                transform: translateY(0) rotate(0deg);
            }
            50% {
                transform: translateY(-25px) rotate(10deg);
            }
        }

        @keyframes warningGlow {
            from {
                filter: drop-shadow(0 0 10px rgba(243, 156, 18, 0.3));
                transform: scale(1);
            }
            to {
                filter: drop-shadow(0 0 20px rgba(243, 156, 18, 0.6));
                transform: scale(1.05);
            }
        }

        @keyframes warningPulse {
            0% {
                transform: translate(-50%, -50%) scale(1);
                opacity: 0.3;
            }
            70% {
                transform: translate(-50%, -50%) scale(1.6);
                opacity: 0;
            }
            100% {
                transform: translate(-50%, -50%) scale(1.6);
                opacity: 0;
            }
        }

        @keyframes rotateIcon {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }

        @keyframes clockTick {
            0%, 100% {
                transform: rotate(0deg);
            }
            50% {
                transform: rotate(6deg);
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
            
            .error-title {
                font-size: 2rem;
            }
            
            .warning-icon {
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

            .recovery-guide {
                padding: 1rem;
            }
        }
    </style>
</head>
<body>
    <!-- Floating elements -->
    <div class="floating-elements">
        <i class="fas fa-exclamation float-element"></i>
        <i class="fas fa-question float-element"></i>
        <i class="fas fa-cog float-element"></i>
        <i class="fas fa-wrench float-element"></i>
    </div>

    <div class="error-container">
        <div class="warning-display">
            <div class="warning-icon">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
        </div>
        
        <h1 class="error-title">Unexpected Error</h1>
        <div class="error-description">
            We encountered an unexpected issue while processing your request. 
            This might be a temporary glitch in our system. Please try the suggested 
            solutions below or contact our support team if the problem persists.
        </div>

        <div class="recovery-guide">
            <h4><i class="fas fa-tools"></i> Quick Recovery Steps</h4>
            <ul>
                <li>Refresh the page to retry your last action</li>
                <li>Clear your browser cache and cookies</li>
                <li>Try using a different browser or incognito mode</li>
                <li>Check your internet connection stability</li>
                <li>Wait a few minutes and try again (temporary server issue)</li>
                <li>Contact support if the error persists after trying above steps</li>
            </ul>
        </div>
        
        <div class="action-buttons">
            <a href="<%= request.getContextPath() %>/HomePage.jsp" class="btn home-button">
                <i class="fas fa-home"></i> Go to Homepage
            </a>
            <a href="javascript:window.location.reload();" class="btn refresh-button">
                <i class="fas fa-sync-alt"></i> Refresh Page
            </a>
            <a href="<%= request.getContextPath() %>/Contact.jsp" class="btn support-button">
                <i class="fas fa-life-ring"></i> Get Support
            </a>
        </div>

        <div class="timestamp-info">
            <i class="fas fa-clock"></i>
            <span>Error occurred at: <%= new java.util.Date() %></span>
        </div>
    </div>

    <script>
        // Add progressive error recovery
        let retryCount = 0;
        const maxRetries = 3;
        
        document.addEventListener('DOMContentLoaded', function() {
            const refreshBtn = document.querySelector('.refresh-button');
            const warningIcon = document.querySelector('.warning-icon i');
            
            // Add interaction feedback to refresh button
            refreshBtn.addEventListener('click', function(e) {
                if (retryCount >= maxRetries) {
                    e.preventDefault();
                    alert('Multiple attempts detected. Please contact support for assistance.');
                    return;
                }
                
                retryCount++;
                this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Refreshing...';
                
                setTimeout(() => {
                    window.location.reload();
                }, 1000);
            });
            
            // Add hover interaction to warning icon
            warningIcon.addEventListener('mouseenter', function() {
                this.style.transform = 'scale(1.1) rotate(5deg)';
                this.style.transition = 'all 0.3s ease';
            });
            
            warningIcon.addEventListener('mouseleave', function() {
                this.style.transform = 'scale(1) rotate(0deg)';
            });
        });
    </script>
</body>
</html>