<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Join TouristDestination - Premium Signup</title>
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Responsive Signup Page Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: clamp(1rem, 4vw, 2rem);
    position: relative;
    overflow: hidden;
}

/* Mobile-first responsive adjustments */
@media (max-width: 768px) {
    body {
        padding: 1rem;
        align-items: flex-start;
        padding-top: 2rem;
    }
}

@media (max-width: 480px) {
    body {
        padding: 0.5rem;
        padding-top: 1rem;
    }
}

body::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: radial-gradient(circle at 30% 70%, rgba(102, 126, 234, 0.3) 0%, transparent 50%),
                radial-gradient(circle at 80% 20%, rgba(118, 75, 162, 0.3) 0%, transparent 50%);
    pointer-events: none;
}

/* Responsive Signup Container */
.signup-container {
    width: 100%;
    max-width: 480px;
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    padding: clamp(2rem, 5vw, 3rem) clamp(1.5rem, 4vw, 2.5rem);
    border-radius: clamp(16px, 3vw, 24px);
    box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15);
    border: 1px solid rgba(255, 255, 255, 0.2);
    position: relative;
    z-index: 10;
    animation: signupSlideUp 0.8s ease-out;
}

@media (max-width: 768px) {
    .signup-container {
        max-width: 100%;
        margin-top: 1rem;
    }
}

@media (max-width: 480px) {
    .signup-container {
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
    }
}

/* Responsive Header */
.signup-header {
    text-align: center;
    margin-bottom: clamp(1.5rem, 4vw, 2.5rem);
}

.travel-badge {
    width: clamp(60px, 10vw, 80px);
    height: clamp(60px, 10vw, 80px);
    margin: 0 auto clamp(1rem, 3vw, 1.5rem);
    background: linear-gradient(135deg, #667eea, #764ba2);
    border-radius: clamp(16px, 3vw, 20px);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: clamp(1.8rem, 4vw, 2.2rem);
    color: white;
    box-shadow: 0 15px 30px rgba(102, 126, 234, 0.3);
    animation: badgePulse 3s ease-in-out infinite;
}

h2 {
    font-size: clamp(1.5rem, 4vw, 2rem);
    font-weight: 700;
    color: #1e293b;
    margin-bottom: 0.5rem;
    line-height: 1.2;
}

.signup-subtitle {
    color: #64748b;
    font-size: clamp(0.8rem, 2vw, 0.95rem);
    line-height: 1.4;
}

/* Responsive Form Styles */
.form-group {
    margin-bottom: clamp(1rem, 3vw, 1.5rem);
    position: relative;
}

.input-wrapper {
    position: relative;
}

.form-group input {
    width: 100%;
    padding: clamp(0.8rem, 2.5vw, 1rem) clamp(0.8rem, 2.5vw, 1rem) clamp(0.8rem, 2.5vw, 1rem) clamp(2.5rem, 6vw, 3rem);
    background: rgba(248, 250, 252, 0.8);
    border: 2px solid #e2e8f0;
    border-radius: clamp(10px, 2vw, 12px);
    color: #1e293b;
    font-size: clamp(0.9rem, 2vw, 1rem);
    font-family: 'Poppins', sans-serif;
    transition: all 0.3s ease;
    backdrop-filter: blur(10px);
    min-height: 44px; /* Touch-friendly minimum */
}

.form-group input:focus {
    outline: none;
    border-color: #667eea;
    background: rgba(255, 255, 255, 0.9);
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    transform: translateY(-2px);
}

@media (max-width: 768px) {
    .form-group input:focus {
        transform: none; /* Reduce animations on mobile for performance */
    }
}

.input-icon {
    position: absolute;
    left: clamp(0.8rem, 2vw, 1rem);
    top: 50%;
    transform: translateY(-50%);
    color: #64748b;
    font-size: clamp(1rem, 2vw, 1.1rem);
    transition: all 0.3s ease;
    pointer-events: none;
}

.form-group input:focus + .input-icon {
    color: #667eea;
    transform: translateY(-50%) scale(1.1);
}

@media (max-width: 768px) {
    .form-group input:focus + .input-icon {
        transform: translateY(-50%); /* Simplify on mobile */
    }
}

/* Responsive Button Styles */
.button-group {
    text-align: center;
    margin-top: clamp(1.5rem, 4vw, 2rem);
}

.signup-btn {
    width: 100%;
    padding: clamp(0.8rem, 2.5vw, 1rem);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border: none;
    border-radius: clamp(10px, 2vw, 12px);
    color: white;
    font-size: clamp(1rem, 2.5vw, 1.1rem);
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
    min-height: 44px; /* Touch-friendly */
}

.signup-btn::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
    transition: left 0.5s ease;
}

.signup-btn:hover::before {
    left: 100%;
}

.signup-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
}

@media (hover: none) {
    .signup-btn:hover {
        transform: none;
    }
    
    .signup-btn:active {
        transform: scale(0.98);
    }
}

.signup-btn:disabled {
    opacity: 0.7;
    cursor: not-allowed;
}

.loading-spinner {
    display: none;
    margin-left: 0.5rem;
}

.login-link {
    display: inline-block;
    margin-top: clamp(1rem, 3vw, 1.5rem);
    color: #667eea;
    text-decoration: none;
    font-size: clamp(0.8rem, 2vw, 0.95rem);
    font-weight: 500;
    transition: all 0.3s ease;
    padding: 0.5rem; /* Larger touch target */
    border-radius: 6px;
}

.login-link:hover {
    color: #764ba2;
    text-decoration: underline;
    background: rgba(102, 126, 234, 0.05);
}

.alert {
    padding: 1rem;
    border-radius: 12px;
    margin-bottom: 1.5rem;
    display: flex;
    align-items: center;
    gap: 0.75rem;
    animation: alertSlide 0.4s ease-out;
}

.alert-error {
    background: rgba(239, 68, 68, 0.1);
    border: 2px solid rgba(239, 68, 68, 0.2);
    color: #dc2626;
}

.alert-success {
    background: rgba(34, 197, 94, 0.1);
    border: 2px solid rgba(34, 197, 94, 0.2);
    color: #16a34a;
}

/* Skeleton Loading */
.skeleton {
    background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
    background-size: 200px 100%;
    animation: shimmer 2s infinite;
    border-radius: 8px;
}

.skeleton-input {
    height: 3.5rem;
    margin-bottom: 1.5rem;
}

/* Animations */
@keyframes signupSlideUp {
    from {
        opacity: 0;
        transform: translateY(50px) scale(0.9);
    }
    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

@keyframes badgePulse {
    0%, 100% {
        transform: scale(1);
        box-shadow: 0 15px 30px rgba(102, 126, 234, 0.3);
    }
    50% {
        transform: scale(1.05);
        box-shadow: 0 20px 40px rgba(102, 126, 234, 0.4);
    }
}

@keyframes alertSlide {
    from {
        opacity: 0;
        transform: translateX(-20px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes shimmer {
    0% {
        background-position: -200px 0;
    }
    100% {
        background-position: calc(200px + 100%) 0;
    }
}

@media (max-width: 480px) {
    body {
        padding: 1rem;
    }
    
    .signup-container {
        padding: 2rem 1.5rem;
    }
    
    h2 {
        font-size: 1.75rem;
    }
}
</style>
</head>
<body>
    <div class="signup-container">
        <div class="signup-header">
            <div class="travel-badge">
                <i class="fas fa-map-marked-alt"></i>
            </div>
            <h2>Join Our Journey</h2>
            <p class="signup-subtitle">Create your account and explore the world with us</p>
        </div>
        
        <% 
        String errorMessage = (String) request.getAttribute("errorMessage");
        String successMessage = (String) request.getAttribute("successMessage");
        if (errorMessage != null && !errorMessage.trim().isEmpty()) { 
        %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> <%= errorMessage %>
            </div>
        <% } %>
        
        <% if (successMessage != null && !successMessage.trim().isEmpty()) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> <%= successMessage %>
            </div>
        <% } %>
        
        <form id="signupForm" action="signup" method="post">
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="text" name="fname" placeholder="First Name" required>
                    <i class="fas fa-user input-icon"></i>
                </div>
            </div>
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="text" name="lname" placeholder="Last Name" required>
                    <i class="fas fa-user-tag input-icon"></i>
                </div>
            </div>
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="text" name="pno" placeholder="Phone Number" required>
                    <i class="fas fa-phone input-icon"></i>
                </div>
            </div>
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="email" name="email" placeholder="Email Address" required>
                    <i class="fas fa-envelope input-icon"></i>
                </div>
            </div>
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="text" name="username" placeholder="Username" required>
                    <i class="fas fa-at input-icon"></i>
                </div>
            </div>
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="password" name="password" placeholder="Password" required>
                    <i class="fas fa-lock input-icon"></i>
                </div>
            </div>
            <div class="button-group">
                <button type="submit" class="signup-btn" id="submitBtn">
                    <span class="btn-text">Create Account</span>
                    <i class="fas fa-spinner fa-spin loading-spinner"></i>
                </button>
                <a href="Login.jsp" class="login-link">Already have an account? Sign in here</a>
            </div>
        </form>
    </div>

    <script>
        document.getElementById('signupForm').addEventListener('submit', function(e) {
            const btn = document.getElementById('submitBtn');
            const btnText = btn.querySelector('.btn-text');
            const spinner = btn.querySelector('.loading-spinner');
            
            btn.disabled = true;
            btnText.textContent = 'Creating Account...';
            spinner.style.display = 'inline-block';
        });

        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
                if (this.value.trim() !== '') {
                    this.style.borderColor = '#22c55e';
                } else {
                    this.style.borderColor = '#e2e8f0';
                }
            });
        });
    </script>
</body>
</html>