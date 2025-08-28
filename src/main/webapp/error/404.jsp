<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lost in Paradise - TouristDestination</title>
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
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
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
                rgba(102, 126, 234, 0.3) 0%, 
                transparent 50%),
                radial-gradient(circle at 80% 20%, 
                rgba(118, 75, 162, 0.3) 0%, 
                transparent 50%),
                radial-gradient(circle at 40% 40%, 
                rgba(240, 147, 251, 0.2) 0%, 
                transparent 50%);
            pointer-events: none;
        }

        .floating-travel-icons {
            position: absolute;
            width: 100%;
            height: 100%;
            overflow: hidden;
            pointer-events: none;
        }

        .travel-icon {
            position: absolute;
            opacity: 0.15;
            color: white;
            animation: travelFloat 8s ease-in-out infinite;
        }

        .travel-icon:nth-child(1) {
            top: 15%;
            left: 10%;
            font-size: 2.5rem;
            animation-delay: 0s;
        }

        .travel-icon:nth-child(2) {
            top: 60%;
            right: 15%;
            font-size: 2rem;
            animation-delay: -3s;
        }

        .travel-icon:nth-child(3) {
            bottom: 20%;
            left: 20%;
            font-size: 1.8rem;
            animation-delay: -6s;
        }

        .travel-icon:nth-child(4) {
            top: 30%;
            right: 30%;
            font-size: 2.2rem;
            animation-delay: -2s;
        }

        .travel-icon:nth-child(5) {
            bottom: 40%;
            right: 10%;
            font-size: 1.5rem;
            animation-delay: -4s;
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
            animation: lostSlideUp 1s ease-out;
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
                rgba(102, 126, 234, 0.05) 0%, 
                transparent 50%);
            border-radius: 24px;
            pointer-events: none;
        }
        
        .travel-scene {
            position: relative;
            margin-bottom: 2rem;
        }

        .luggage-icon {
            font-size: 5rem;
            color: #667eea;
            margin-bottom: 1rem;
            animation: luggageWobble 3s ease-in-out infinite;
        }
        
        .error-code {
            font-size: 8rem;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            margin: 0;
            text-shadow: 0 5px 15px rgba(102, 126, 234, 0.2);
            animation: codeGlow 2s ease-in-out infinite alternate;
            line-height: 1;
        }
        
        .error-message {
            font-size: 1.75rem;
            margin: 1.5rem 0;
            color: #667eea;
            font-weight: 600;
        }
        
        .error-description {
            font-size: 1.1rem;
            margin-bottom: 2.5rem;
            color: #64748b;
            line-height: 1.6;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }

        .journey-suggestions {
            background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
            border: 2px solid #0ea5e9;
            border-radius: 16px;
            padding: 1.5rem;
            margin: 2rem 0;
            text-align: left;
            position: relative;
            overflow: hidden;
        }

        .journey-suggestions::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 100% 0%, 
                rgba(14, 165, 233, 0.1) 0%, 
                transparent 50%);
            pointer-events: none;
        }

        .journey-suggestions h4 {
            color: #0369a1;
            margin-bottom: 1rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            font-size: 1.1rem;
            font-weight: 600;
            position: relative;
            z-index: 2;
        }

        .journey-suggestions h4 i {
            color: #0ea5e9;
            animation: compass 4s linear infinite;
        }

        .journey-suggestions ul {
            color: #075985;
            margin: 0;
            padding-left: 1.5rem;
            position: relative;
            z-index: 2;
        }

        .journey-suggestions li {
            margin: 0.75rem 0;
            font-weight: 500;
        }

        .journey-suggestions li::marker {
            color: #0ea5e9;
        }
        
        .action-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
            margin-bottom: 2rem;
        }
        
        .back-button {
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            padding: 1rem 2rem;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            text-decoration: none;
            border-radius: 16px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
        }

        .back-button::before {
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

        .back-button:hover::before {
            left: 100%;
        }
        
        .back-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
        }

        .explore-button {
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
            padding: 1rem 2rem;
            background: linear-gradient(135deg, #22c55e, #16a34a);
            color: white;
            text-decoration: none;
            border-radius: 16px;
            font-weight: 600;
            font-size: 1rem;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(34, 197, 94, 0.3);
        }

        .explore-button::before {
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

        .explore-button:hover::before {
            left: 100%;
        }

        .explore-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(34, 197, 94, 0.4);
        }

        .fun-fact {
            background: linear-gradient(135deg, #fef7ff 0%, #f3e8ff 100%);
            border-radius: 12px;
            padding: 1.5rem;
            border-top: 3px solid #a855f7;
            position: relative;
        }

        .fun-fact::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: radial-gradient(circle at 0% 100%, 
                rgba(168, 85, 247, 0.05) 0%, 
                transparent 50%);
            border-radius: 12px;
            pointer-events: none;
        }

        .fun-fact p {
            color: #7c2d12;
            margin: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.75rem;
            font-weight: 500;
            position: relative;
            z-index: 2;
            font-style: italic;
        }

        .fun-fact i {
            color: #a855f7;
            animation: sparkle 2s ease-in-out infinite;
        }
        
        /* Animations */
        @keyframes lostSlideUp {
            from {
                opacity: 0;
                transform: translateY(60px) scale(0.9);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        @keyframes travelFloat {
            0%, 100% {
                transform: translateY(0) rotate(0deg);
            }
            50% {
                transform: translateY(-30px) rotate(15deg);
            }
        }

        @keyframes luggageWobble {
            0%, 100% {
                transform: rotate(0deg);
            }
            25% {
                transform: rotate(-5deg);
            }
            75% {
                transform: rotate(5deg);
            }
        }

        @keyframes codeGlow {
            from {
                filter: drop-shadow(0 0 5px rgba(102, 126, 234, 0.3));
            }
            to {
                filter: drop-shadow(0 0 15px rgba(102, 126, 234, 0.6));
            }
        }

        @keyframes compass {
            from {
                transform: rotate(0deg);
            }
            to {
                transform: rotate(360deg);
            }
        }

        @keyframes sparkle {
            0%, 100% {
                opacity: 1;
                transform: scale(1) rotate(0deg);
            }
            50% {
                opacity: 0.7;
                transform: scale(1.2) rotate(180deg);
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
            
            .luggage-icon {
                font-size: 4rem;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .back-button, .explore-button {
                width: 100%;
                justify-content: center;
            }

            .journey-suggestions {
                padding: 1rem;
            }
        }
    </style>
</head>
<body>
    <!-- Floating travel icons -->
    <div class="floating-travel-icons">
        <i class="fas fa-plane travel-icon"></i>
        <i class="fas fa-ship travel-icon"></i>
        <i class="fas fa-map travel-icon"></i>
        <i class="fas fa-compass travel-icon"></i>
        <i class="fas fa-camera travel-icon"></i>
    </div>

    <div class="error-container">
        <div class="travel-scene">
            <div class="luggage-icon">
                <i class="fas fa-suitcase-rolling"></i>
            </div>
        </div>
        
        <div class="error-code">404</div>
        <div class="error-message">Lost in Paradise!</div>
        <div class="error-description">
            It seems this destination is off the beaten path. The page you're searching for 
            has wandered off on its own adventure, but don't worry – there are plenty of 
            amazing places to explore!
        </div>

        <div class="journey-suggestions">
            <h4><i class="fas fa-compass"></i> Navigation Suggestions</h4>
            <ul>
                <li>Start fresh from our homepage with curated destinations</li>
                <li>Use the search feature to find your dream vacation</li>
                <li>Browse our popular travel packages</li>
                <li>Check your URL for any typos in the destination path</li>
                <li>Contact our travel experts for personalized recommendations</li>
            </ul>
        </div>
        
        <div class="action-buttons">
            <a href="<%= request.getContextPath() %>/HomePage.jsp" class="back-button">
                <i class="fas fa-home"></i> Return Home
            </a>
            <a href="<%= request.getContextPath() %>/DestinationDetails.jsp" class="explore-button">
                <i class="fas fa-map-marked-alt"></i> Explore Destinations
            </a>
        </div>

        <div class="fun-fact">
            <p>
                <i class="fas fa-lightbulb"></i>
                Fun fact: Getting lost sometimes leads to the most incredible discoveries!
            </p>
        </div>
    </div>

    <script>
        // Add interactive elements
        document.addEventListener('DOMContentLoaded', function() {
            const container = document.querySelector('.error-container');
            const luggageIcon = document.querySelector('.luggage-icon i');
            
            // Add subtle hover interaction to luggage
            luggageIcon.addEventListener('mouseenter', function() {
                this.style.transform = 'scale(1.1) rotate(10deg)';
                this.style.transition = 'all 0.3s ease';
            });
            
            luggageIcon.addEventListener('mouseleave', function() {
                this.style.transform = 'scale(1) rotate(0deg)';
            });
        });
    </script>
</body>
</html>