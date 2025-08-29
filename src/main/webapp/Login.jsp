<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
<title>Login - TouristDestination</title>
<link rel="stylesheet" href="css/responsive-framework.css">
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Custom Scrollbar Styling */
::-webkit-scrollbar {
    width: 8px;
}

::-webkit-scrollbar-track {
    background: rgba(255, 255, 255, 0.1);
    border-radius: 4px;
}

::-webkit-scrollbar-thumb {
    background: rgba(255, 255, 255, 0.3);
    border-radius: 4px;
    transition: background 0.3s ease;
}

::-webkit-scrollbar-thumb:hover {
    background: rgba(255, 255, 255, 0.5);
}

/* Scroll Indicator for better UX */
.scroll-indicator {
    position: fixed;
    bottom: 20px;
    left: 50%;
    transform: translateX(-50%);
    color: rgba(255, 255, 255, 0.6);
    font-size: 1.5rem;
    animation: bounce 2s ease-in-out infinite;
    pointer-events: none;
    z-index: 1000;
    transition: opacity 0.3s ease;
}

.scroll-indicator.hidden {
    opacity: 0;
}

@keyframes bounce {
    0%, 20%, 50%, 80%, 100% {
        transform: translateX(-50%) translateY(0);
    }
    40% {
        transform: translateX(-50%) translateY(-10px);
    }
    60% {
        transform: translateX(-50%) translateY(-5px);
    }
}

/* Hide scroll indicator on mobile when keyboard is visible */
@media (max-width: 768px) {
    .scroll-indicator {
        display: none;
    }
}

/* Firefox scrollbar styling */
html {
    scrollbar-width: thin;
    scrollbar-color: rgba(255, 255, 255, 0.3) rgba(255, 255, 255, 0.1);
}

/* Responsive Login Page Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
    min-height: 100vh;
    background: linear-gradient(135deg, 
        #667eea 0%, 
        #764ba2 50%, 
        #f093fb 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: clamp(1rem, 4vw, 2rem);
    position: relative;
    /* Removed overflow: hidden to enable scrolling */
    overflow-x: hidden; /* Only hide horizontal overflow */
    overflow-y: auto;   /* Enable vertical scrolling */
}

/* Enhanced responsive design for different screen sizes */
@media (min-width: 1200px) {
    body {
        padding: 2rem 4rem;
    }
    
    .login-container {
        max-width: 500px;
        padding: 3.5rem;
    }
}

@media (min-width: 1440px) {
    body {
        padding: 3rem 6rem;
    }
    
    .login-container {
        max-width: 600px;
        padding: 4rem;
    }
}

@media (min-width: 1920px) {
    body {
        padding: 4rem 8rem;
    }
    
    .login-container {
        max-width: 700px;
        padding: 5rem;
    }
}

/* Mobile-first responsive adjustments */
@media (max-width: 768px) {
    body {
        padding: 1rem;
        align-items: flex-start;
        padding-top: 2rem;
        /* Ensure proper scrolling on mobile */
        min-height: 100vh;
        height: auto;
    }
}

@media (max-width: 480px) {
    body {
        padding: 0.5rem;
        padding-top: 1rem;
        /* Additional mobile adjustments for scrolling */
        min-height: 100vh;
        height: auto;
    }
}

/* Animated Background */
body::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: url('Assets/paris1.jpg') center/cover no-repeat;
    opacity: 0.1;
    z-index: -2;
}

body::after {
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
        rgba(240, 147, 251, 0.3) 0%, 
        transparent 50%);
    z-index: -1;
}

/* Responsive Floating Shapes */
.floating-shape {
    position: absolute;
    opacity: 0.1;
    animation: float 6s ease-in-out infinite;
    pointer-events: none;
}

.shape-1 {
    top: 10%;
    left: 10%;
    font-size: clamp(2rem, 4vw, 3rem);
    animation-delay: 0s;
}

.shape-2 {
    top: 20%;
    right: 15%;
    font-size: clamp(1.5rem, 3vw, 2.5rem);
    animation-delay: -2s;
}

.shape-3 {
    bottom: 20%;
    left: 15%;
    font-size: clamp(2.5rem, 4vw, 3.5rem);
    animation-delay: -4s;
}

.shape-4 {
    bottom: 10%;
    right: 20%;
    font-size: clamp(1.2rem, 2.5vw, 2rem);
    animation-delay: -1s;
}

@media (max-width: 768px) {
    .floating-shape {
        display: none; /* Hide decorative elements on mobile */
    }
}

/* Responsive Login Container */
.login-container {
    width: 100%;
    max-width: 450px;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(20px);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 24px;
    padding: clamp(2rem, 5vw, 3rem);
    box-shadow: 
        0 25px 50px rgba(0, 0, 0, 0.15),
        inset 0 1px 0 rgba(255, 255, 255, 0.3);
    position: relative;
    animation: slideUp 0.8s ease-out;
    transform-style: preserve-3d;
}

@media (max-width: 768px) {
    .login-container {
        max-width: 100%;
        border-radius: 20px;
        margin-top: 1rem;
    }
}

@media (max-width: 480px) {
    .login-container {
        border-radius: 16px;
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
    }
}

.login-container::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: linear-gradient(135deg, 
        rgba(255, 255, 255, 0.1) 0%, 
        transparent 50%, 
        rgba(255, 255, 255, 0.05) 100%);
    border-radius: inherit;
    pointer-events: none;
}

/* Responsive Header */
.login-header {
    text-align: center;
    margin-bottom: clamp(1.5rem, 4vw, 2.5rem);
}

.login-icon {
    width: clamp(60px, 10vw, 80px);
    height: clamp(60px, 10vw, 80px);
    margin: 0 auto clamp(1rem, 3vw, 1.5rem);
    background: linear-gradient(135deg, 
        rgba(255, 255, 255, 0.2) 0%, 
        rgba(255, 255, 255, 0.1) 100%);
    border-radius: clamp(16px, 3vw, 20px);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: clamp(1.5rem, 3vw, 2rem);
    color: white;
    box-shadow: 
        0 15px 30px rgba(0, 0, 0, 0.1),
        inset 0 1px 0 rgba(255, 255, 255, 0.3);
    animation: pulse 2s ease-in-out infinite;
}

.login-title {
    font-size: clamp(1.5rem, 4vw, 2rem);
    font-weight: 600;
    color: white;
    margin-bottom: 0.5rem;
    text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    line-height: 1.2;
}

.login-subtitle {
    color: rgba(255, 255, 255, 0.8);
    font-size: clamp(0.8rem, 2vw, 0.95rem);
    font-weight: 300;
    line-height: 1.4;
}

/* Responsive Form Styles */
.login-form {
    display: flex;
    flex-direction: column;
    gap: clamp(1rem, 3vw, 1.5rem);
}

.form-group {
    position: relative;
}

.form-input {
    width: 100%;
    padding: clamp(0.8rem, 2.5vw, 1rem) clamp(0.8rem, 2.5vw, 1rem) clamp(0.8rem, 2.5vw, 1rem) clamp(2.5rem, 6vw, 3rem);
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: clamp(10px, 2vw, 12px);
    color: white;
    font-size: clamp(0.9rem, 2vw, 1rem);
    font-family: 'Poppins', sans-serif;
    backdrop-filter: blur(10px);
    transition: all 0.3s ease;
    box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
    min-height: 44px; /* Touch-friendly minimum */
}

.form-input::placeholder {
    color: rgba(255, 255, 255, 0.6);
    font-size: clamp(0.8rem, 2vw, 0.9rem);
}

.form-input:focus {
    outline: none;
    border-color: rgba(255, 255, 255, 0.4);
    background: rgba(255, 255, 255, 0.15);
    box-shadow: 
        inset 0 2px 4px rgba(0, 0, 0, 0.1),
        0 0 0 2px rgba(255, 255, 255, 0.1);
    transform: translateY(-2px);
}

.form-icon {
    position: absolute;
    left: 1rem;
    top: 50%;
    transform: translateY(-50%);
    color: rgba(255, 255, 255, 0.6);
    font-size: 1rem;
    pointer-events: none;
    transition: all 0.3s ease;
}

.form-input:focus + .form-icon {
    color: rgba(255, 255, 255, 0.9);
    transform: translateY(-50%) scale(1.1);
}

/* Button */
.login-button {
    width: 100%;
    padding: 1rem;
    background: linear-gradient(135deg, 
        rgba(255, 255, 255, 0.2) 0%, 
        rgba(255, 255, 255, 0.1) 100%);
    border: 1px solid rgba(255, 255, 255, 0.3);
    border-radius: 12px;
    color: white;
    font-size: 1.1rem;
    font-weight: 600;
    font-family: 'Poppins', sans-serif;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;
    backdrop-filter: blur(10px);
    box-shadow: 
        0 8px 25px rgba(0, 0, 0, 0.1),
        inset 0 1px 0 rgba(255, 255, 255, 0.3);
}

.login-button::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, 
        transparent, 
        rgba(255, 255, 255, 0.2), 
        transparent);
    transition: left 0.5s ease;
}

.login-button:hover::before {
    left: 100%;
}

.login-button:hover {
    transform: translateY(-2px);
    box-shadow: 
        0 15px 35px rgba(0, 0, 0, 0.15),
        inset 0 1px 0 rgba(255, 255, 255, 0.4);
    background: linear-gradient(135deg, 
        rgba(255, 255, 255, 0.25) 0%, 
        rgba(255, 255, 255, 0.15) 100%);
}

.login-button:active {
    transform: translateY(0);
}

/* Links */
.login-links {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    margin-top: 1.5rem;
    text-align: center;
}

.login-link {
    color: rgba(255, 255, 255, 0.8);
    text-decoration: none;
    font-size: 0.95rem;
    padding: 0.75rem;
    border-radius: 8px;
    transition: all 0.3s ease;
    position: relative;
}

.login-link:hover {
    color: white;
    background: rgba(255, 255, 255, 0.1);
    transform: translateY(-1px);
}

.admin-link {
    background: rgba(220, 53, 69, 0.2);
    border: 1px solid rgba(220, 53, 69, 0.3);
    color: #fff;
    margin-top: 0.5rem;
}

.admin-link:hover {
    background: rgba(220, 53, 69, 0.3);
    border-color: rgba(220, 53, 69, 0.5);
}

/* Alert Messages */
.alert {
    padding: 1rem;
    border-radius: 12px;
    margin-bottom: 1.5rem;
    backdrop-filter: blur(10px);
    border: 1px solid;
    display: flex;
    align-items: center;
    gap: 0.75rem;
    animation: slideIn 0.4s ease-out;
}

.alert-error {
    background: rgba(239, 68, 68, 0.15);
    border-color: rgba(239, 68, 68, 0.3);
    color: #fff;
}

.alert-success {
    background: rgba(34, 197, 94, 0.15);
    border-color: rgba(34, 197, 94, 0.3);
    color: #fff;
}

/* Animations */
@keyframes slideUp {
    from {
        opacity: 0;
        transform: translateY(50px) rotateX(10deg);
    }
    to {
        opacity: 1;
        transform: translateY(0) rotateX(0deg);
    }
}

@keyframes slideIn {
    from {
        opacity: 0;
        transform: translateX(-20px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes pulse {
    0%, 100% {
        transform: scale(1);
    }
    50% {
        transform: scale(1.05);
    }
}

@keyframes float {
    0%, 100% {
        transform: translateY(0) rotate(0deg);
    }
    50% {
        transform: translateY(-20px) rotate(180deg);
    }
}

/* Responsive Design */
@media (max-width: 768px) {
    .login-container {
        margin-top: 1rem;
        margin-bottom: 2rem; /* Add bottom margin for better scrolling */
    }
}

@media (max-width: 480px) {
    body {
        padding: 1rem;
        /* Ensure adequate spacing for mobile scrolling */
        padding-top: 2rem;
        padding-bottom: 2rem;
    }
    
    .login-container {
        padding: 2rem;
        border-radius: 20px;
        margin-bottom: 3rem; /* Extra margin for mobile scrolling */
    }
    
    .login-title {
        font-size: 1.75rem;
    }
    
    .form-input {
        padding: 0.875rem 0.875rem 0.875rem 2.75rem;
    }
}

/* Loading Animation */
.loading {
    pointer-events: none;
    opacity: 0.7;
}

.loading .login-button::after {
    content: '';
    position: absolute;
    width: 20px;
    height: 20px;
    border: 2px solid transparent;
    border-top: 2px solid white;
    border-radius: 50%;
    right: 1rem;
    top: 50%;
    transform: translateY(-50%);
    animation: spin 1s linear infinite;
}

@keyframes spin {
    0% { transform: translateY(-50%) rotate(0deg); }
    100% { transform: translateY(-50%) rotate(360deg); }
}

</style>
</head>
<body>
    <!-- Floating Background Shapes -->
    <div class="floating-shape shape-1">
        <i class="fas fa-plane"></i>
    </div>
    <div class="floating-shape shape-2">
        <i class="fas fa-compass"></i>
    </div>
    <div class="floating-shape shape-3">
        <i class="fas fa-map-marked-alt"></i>
    </div>
    <div class="floating-shape shape-4">
        <i class="fas fa-globe"></i>
    </div>

    <!-- Scroll Indicator -->
    <div class="scroll-indicator" id="scrollIndicator">
        <i class="fas fa-chevron-down"></i>
    </div>

    <div class="login-container">
        <div class="login-header">
            <div class="login-icon">
                <i class="fas fa-user-circle"></i>
            </div>
            <h1 class="login-title">Welcome Back</h1>
            <p class="login-subtitle">Sign in to continue your journey</p>
        </div>
        
        <% 
        String errorMessage = (String) request.getAttribute("errorMessage");
        String successMessage = (String) request.getAttribute("successMessage");
        if (errorMessage != null) { 
        %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                <span><%= errorMessage %></span>
            </div>
        <% } %>
        
        <% if (successMessage != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                <span><%= successMessage %></span>
            </div>
        <% } %>
        
        <form action="login" method="post" class="login-form" id="loginForm">
            <div class="form-group">
                <input type="text" name="username" class="form-input" placeholder="Username" required>
                <i class="fas fa-user form-icon"></i>
            </div>
            
            <div class="form-group">
                <input type="password" name="password" class="form-input" placeholder="Password" required>
                <i class="fas fa-lock form-icon"></i>
            </div>
            
            <button type="submit" class="login-button">
                Sign In
            </button>
        </form>
        
        <div class="login-links">
            <a href="CA.jsp" class="login-link">
                <i class="fas fa-user-plus"></i>
                Don't have an account? Create one here
            </a>
            
            <a href="AdminLogin.jsp" class="login-link admin-link">
                <i class="fas fa-shield-alt"></i>
                Admin Portal Access
            </a>
        </div>
    </div>

    <script>
    // Enhanced scroll behavior
    document.documentElement.style.scrollBehavior = 'smooth';
    
    document.addEventListener('DOMContentLoaded', function() {
        const loginForm = document.getElementById('loginForm');
        const loginContainer = document.querySelector('.login-container');
        const inputs = document.querySelectorAll('.form-input');
        
        // Add floating label effect
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.classList.add('focused');
            });
            
            input.addEventListener('blur', function() {
                if (!this.value) {
                    this.parentElement.classList.remove('focused');
                }
            });
            
            // Check if input has value on page load
            if (input.value) {
                input.parentElement.classList.add('focused');
            }
        });
        
        // Form submission with loading state
        loginForm.addEventListener('submit', function(e) {
            const button = this.querySelector('.login-button');
            
            // Add loading state
            loginContainer.classList.add('loading');
            button.textContent = 'Signing In...';
            
            // Add subtle shake animation on form submission
            loginContainer.style.animation = 'none';
            setTimeout(() => {
                loginContainer.style.animation = 'slideUp 0.3s ease-out';
            }, 10);
        });
        
        // Add ripple effect to buttons
        const buttons = document.querySelectorAll('.login-button, .login-link');
        buttons.forEach(button => {
            button.addEventListener('click', function(e) {
                const rect = this.getBoundingClientRect();
                const ripple = document.createElement('span');
                const size = Math.max(rect.width, rect.height);
                const x = e.clientX - rect.left - size / 2;
                const y = e.clientY - rect.top - size / 2;
                
                ripple.style.width = ripple.style.height = size + 'px';
                ripple.style.left = x + 'px';
                ripple.style.top = y + 'px';
                ripple.classList.add('ripple-effect');
                
                this.appendChild(ripple);
                
                setTimeout(() => {
                    ripple.remove();
                }, 600);
            });
        });
        
        // Add keyboard shortcuts
        document.addEventListener('keydown', function(e) {
            // Enter key to submit form
            if (e.key === 'Enter' && document.activeElement.type !== 'submit') {
                loginForm.submit();
            }
        });
        
        // Add parallax effect to floating shapes
        document.addEventListener('mousemove', function(e) {
            const shapes = document.querySelectorAll('.floating-shape');
            const x = e.clientX / window.innerWidth;
            const y = e.clientY / window.innerHeight;
            
            shapes.forEach((shape, index) => {
                const speed = (index + 1) * 0.5;
                const xPos = (x - 0.5) * speed * 20;
                const yPos = (y - 0.5) * speed * 20;
                
                shape.style.transform = `translate(${xPos}px, ${yPos}px) rotate(${(x + y) * 45}deg)`;
            });
        });
        
        // Auto-hide alerts after 5 seconds
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(alert => {
            setTimeout(() => {
                alert.style.animation = 'slideOut 0.4s ease-out';
                setTimeout(() => {
                    alert.remove();
                }, 400);
            }, 5000);
        });
        
        // Scroll indicator functionality
        const scrollIndicator = document.getElementById('scrollIndicator');
        
        function checkScrollIndicator() {
            const scrollHeight = document.documentElement.scrollHeight;
            const clientHeight = document.documentElement.clientHeight;
            const scrollTop = window.pageYOffset || document.documentElement.scrollTop;
            
            // Hide indicator if page doesn't need scrolling or user has scrolled
            if (scrollHeight <= clientHeight || scrollTop > 50) {
                if (scrollIndicator) {
                    scrollIndicator.classList.add('hidden');
                }
            } else {
                if (scrollIndicator) {
                    scrollIndicator.classList.remove('hidden');
                }
            }
        }
        
        // Check scroll indicator on load and resize
        checkScrollIndicator();
        window.addEventListener('scroll', checkScrollIndicator);
        window.addEventListener('resize', checkScrollIndicator);
    });
    
    // Add CSS for ripple effect and slide out animation
    const style = document.createElement('style');
    style.textContent = `
        .ripple-effect {
            position: absolute;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.3);
            pointer-events: none;
            transform: scale(0);
            animation: ripple 0.6s linear;
        }
        
        @keyframes ripple {
            to {
                transform: scale(2);
                opacity: 0;
            }
        }
        
        @keyframes slideOut {
            to {
                opacity: 0;
                transform: translateX(20px);
            }
        }
        
        .form-group.focused .form-icon {
            color: rgba(255, 255, 255, 0.9);
            transform: translateY(-50%) scale(1.1);
        }
    `;
    document.head.appendChild(style);
    </script>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
</body>
</html>
