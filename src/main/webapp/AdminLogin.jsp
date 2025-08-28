<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Portal - TouristDestination</title>
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Custom Scrollbar Styling for Dark Theme */
::-webkit-scrollbar {
  width: 8px;
}

::-webkit-scrollbar-track {
  background: rgba(30, 41, 59, 0.3);
  border-radius: 4px;
}

::-webkit-scrollbar-thumb {
  background: rgba(239, 68, 68, 0.4);
  border-radius: 4px;
  transition: background 0.3s ease;
}

::-webkit-scrollbar-thumb:hover {
  background: rgba(239, 68, 68, 0.6);
}

/* Scroll Indicator for better UX - Dark Theme */
.scroll-indicator {
  position: fixed;
  bottom: 20px;
  left: 50%;
  transform: translateX(-50%);
  color: rgba(239, 68, 68, 0.6);
  font-size: 1.5rem;
  animation: adminBounce 2s ease-in-out infinite;
  pointer-events: none;
  z-index: 1000;
  transition: opacity 0.3s ease;
}

.scroll-indicator.hidden {
  opacity: 0;
}

@keyframes adminBounce {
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
  scrollbar-color: rgba(239, 68, 68, 0.4) rgba(30, 41, 59, 0.3);
}

/* Premium Admin Login Styles */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Poppins', sans-serif;
  min-height: 100vh;
  background: linear-gradient(135deg, 
    #1e293b 0%, 
    #334155 50%, 
    #475569 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: clamp(1rem, 4vw, 2rem);
  position: relative;
  /* Removed overflow: hidden to enable scrolling */
  overflow-x: hidden; /* Only hide horizontal overflow */
  overflow-y: auto;   /* Enable vertical scrolling */
  font-size: clamp(0.9rem, 2vw, 1rem);
}

/* Dark theme background */
body::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: url('Assets/newyork1.jpg') center/cover no-repeat;
  opacity: 0.05;
  z-index: -2;
}

body::after {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: radial-gradient(circle at 30% 70%, 
    rgba(239, 68, 68, 0.2) 0%, 
    transparent 50%),
    radial-gradient(circle at 70% 30%, 
    rgba(99, 102, 241, 0.2) 0%, 
    transparent 50%);
  z-index: -1;
}

/* Security-themed floating elements */
.security-element {
  position: absolute;
  color: rgba(239, 68, 68, 0.1);
  font-size: 2rem;
  animation: securityFloat 8s ease-in-out infinite;
  pointer-events: none;
}

.security-element:nth-child(1) {
  top: 15%;
  left: 10%;
  animation-delay: 0s;
}

.security-element:nth-child(2) {
  top: 25%;
  right: 15%;
  animation-delay: -3s;
}

.security-element:nth-child(3) {
  bottom: 25%;
  left: 20%;
  animation-delay: -6s;
}

.security-element:nth-child(4) {
  bottom: 15%;
  right: 10%;
  animation-delay: -1.5s;
}

@keyframes securityFloat {
  0%, 100% {
    transform: translateY(0) rotate(0deg);
    opacity: 0.1;
  }
  50% {
    transform: translateY(-30px) rotate(180deg);
    opacity: 0.2;
  }
}

/* Admin login container */
.admin-login-container {
  width: 100%;
  max-width: clamp(320px, 90vw, 480px);
  background: rgba(30, 41, 59, 0.3);
  backdrop-filter: blur(25px);
  border: 1px solid rgba(239, 68, 68, 0.2);
  border-radius: clamp(16px, 3vw, 24px);
  padding: clamp(2rem, 6vw, 3rem);
  box-shadow: 
    0 25px 50px rgba(0, 0, 0, 0.3),
    inset 0 1px 0 rgba(239, 68, 68, 0.1);
  position: relative;
  animation: adminSlideUp 0.8s ease-out;
}

.admin-login-container::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, 
    rgba(239, 68, 68, 0.1) 0%, 
    transparent 50%, 
    rgba(99, 102, 241, 0.05) 100%);
  border-radius: 24px;
  pointer-events: none;
}

/* Admin header */
.admin-header {
  text-align: center;
  margin-bottom: 2.5rem;
}

.admin-badge {
  width: clamp(70px, 15vw, 90px);
  height: clamp(70px, 15vw, 90px);
  margin: 0 auto clamp(1.2rem, 3vw, 1.5rem);
  background: linear-gradient(135deg, 
    rgba(239, 68, 68, 0.2) 0%, 
    rgba(220, 38, 38, 0.3) 100%);
  border-radius: clamp(18px, 4vw, 22px);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: clamp(2rem, 5vw, 2.5rem);
  color: #ef4444;
  box-shadow: 
    0 15px 30px rgba(239, 68, 68, 0.2),
    inset 0 1px 0 rgba(255, 255, 255, 0.1);
  animation: adminPulse 3s ease-in-out infinite;
  border: 2px solid rgba(239, 68, 68, 0.3);
}

.admin-title {
  font-size: clamp(1.8rem, 4vw, 2.2rem);
  font-weight: 700;
  color: #ef4444;
  margin-bottom: clamp(0.4rem, 1vw, 0.5rem);
  text-shadow: 0 2px 8px rgba(239, 68, 68, 0.3);
  letter-spacing: -0.5px;
  line-height: 1.2;
}

.admin-subtitle {
  color: rgba(239, 68, 68, 0.8);
  font-size: clamp(0.85rem, 2vw, 0.95rem);
  font-weight: 400;
  line-height: 1.4;
}

/* Admin form */
.admin-form {
  display: flex;
  flex-direction: column;
  gap: clamp(1.4rem, 3vw, 1.75rem);
}

.admin-form-group {
  position: relative;
}

.admin-input {
  width: 100%;
  padding: 1.2rem 1.2rem 1.2rem 3.5rem;
  background: rgba(30, 41, 59, 0.4);
  border: 2px solid rgba(239, 68, 68, 0.2);
  border-radius: 14px;
  color: #f1f5f9;
  font-size: 1rem;
  font-family: 'Poppins', sans-serif;
  backdrop-filter: blur(15px);
  transition: all 0.4s ease;
  box-shadow: inset 0 2px 8px rgba(0, 0, 0, 0.2);
}

.admin-input::placeholder {
  color: rgba(239, 68, 68, 0.5);
}

.admin-input:focus {
  outline: none;
  border-color: #ef4444;
  background: rgba(30, 41, 59, 0.6);
  box-shadow: 
    inset 0 2px 8px rgba(0, 0, 0, 0.2),
    0 0 0 3px rgba(239, 68, 68, 0.2);
  transform: translateY(-2px);
}

.admin-icon {
  position: absolute;
  left: 1.2rem;
  top: 50%;
  transform: translateY(-50%);
  color: rgba(239, 68, 68, 0.6);
  font-size: 1.1rem;
  pointer-events: none;
  transition: all 0.4s ease;
}

.admin-input:focus + .admin-icon {
  color: #ef4444;
  transform: translateY(-50%) scale(1.15);
}

/* Admin button */
.admin-button {
  width: 100%;
  padding: 1.2rem;
  background: linear-gradient(135deg, 
    rgba(239, 68, 68, 0.8) 0%, 
    rgba(220, 38, 38, 0.9) 100%);
  border: 2px solid rgba(239, 68, 68, 0.4);
  border-radius: 14px;
  color: white;
  font-size: 1.1rem;
  font-weight: 600;
  font-family: 'Poppins', sans-serif;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
  backdrop-filter: blur(15px);
  box-shadow: 
    0 8px 25px rgba(239, 68, 68, 0.3),
    inset 0 1px 0 rgba(255, 255, 255, 0.2);
  text-transform: uppercase;
  letter-spacing: 1px;
}

.admin-button::before {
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

.admin-button:hover::before {
  left: 100%;
}

.admin-button:hover {
  transform: translateY(-3px);
  box-shadow: 
    0 15px 40px rgba(239, 68, 68, 0.4),
    inset 0 1px 0 rgba(255, 255, 255, 0.3);
  border-color: rgba(239, 68, 68, 0.6);
}

.admin-button:active {
  transform: translateY(-1px);
}

/* Footer */
.admin-footer {
  text-align: center;
  margin-top: 2rem;
  padding-top: 2rem;
  border-top: 1px solid rgba(239, 68, 68, 0.2);
}

.footer-text {
  font-size: 0.85rem;
  color: rgba(239, 68, 68, 0.6);
  font-weight: 400;
}

.back-link {
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  color: rgba(239, 68, 68, 0.7);
  text-decoration: none;
  font-size: 0.9rem;
  margin-top: 1rem;
  padding: 0.5rem 1rem;
  border-radius: 8px;
  transition: all 0.3s ease;
}

.back-link:hover {
  color: #ef4444;
  background: rgba(239, 68, 68, 0.1);
  transform: translateY(-1px);
}

/* Alert messages */
.admin-alert {
  padding: 1rem;
  border-radius: 12px;
  margin-bottom: 1.5rem;
  backdrop-filter: blur(15px);
  border: 2px solid;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  animation: adminSlideIn 0.4s ease-out;
}

.admin-alert-error {
  background: rgba(239, 68, 68, 0.2);
  border-color: rgba(239, 68, 68, 0.4);
  color: #fca5a5;
}

/* Animations */
@keyframes adminSlideUp {
  from {
    opacity: 0;
    transform: translateY(60px) scale(0.9);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}

@keyframes adminSlideIn {
  from {
    opacity: 0;
    transform: translateX(-30px);
  }
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

@keyframes adminPulse {
  0%, 100% {
    transform: scale(1);
    box-shadow: 
      0 15px 30px rgba(239, 68, 68, 0.2),
      inset 0 1px 0 rgba(255, 255, 255, 0.1);
  }
  50% {
    transform: scale(1.05);
    box-shadow: 
      0 20px 40px rgba(239, 68, 68, 0.3),
      inset 0 1px 0 rgba(255, 255, 255, 0.2);
  }
}

/* Responsive design */
@media (max-width: 768px) {
  body {
    align-items: flex-start;
    padding-top: 2rem;
    min-height: 100vh;
    height: auto;
  }
  
  .admin-login-container {
    margin-top: 1rem;
    margin-bottom: 2rem;
  }
  
  .security-element {
    display: none; /* Hide decorative elements on tablets and mobile */
  }
}

@media (max-width: 480px) {
  body {
    padding: 1rem;
    /* Ensure proper scrolling on mobile */
    min-height: 100vh;
    height: auto;
    align-items: flex-start;
    padding-top: 2rem;
  }
  
  .admin-login-container {
    padding: 2rem;
    border-radius: 20px;
    margin-top: 1rem;
    margin-bottom: 2rem; /* Add bottom margin for better scrolling */
  }
  
  .admin-title {
    font-size: 1.9rem;
  }
  
  .admin-badge {
    width: 75px;
    height: 75px;
    font-size: 2rem;
  }
}

</style>
</head>
<body>
  <!-- Security-themed floating elements -->
  <div class="security-element">
    <i class="fas fa-shield-alt"></i>
  </div>
  <div class="security-element">
    <i class="fas fa-lock"></i>
  </div>
  <div class="security-element">
    <i class="fas fa-key"></i>
  </div>
  <div class="security-element">
    <i class="fas fa-user-shield"></i>
  </div>

  <!-- Scroll Indicator -->
  <div class="scroll-indicator" id="scrollIndicator">
    <i class="fas fa-chevron-down"></i>
  </div>

  <div class="admin-login-container">
    <div class="admin-header">
      <div class="admin-badge">
        <i class="fas fa-user-shield"></i>
      </div>
      <h1 class="admin-title">Admin Portal</h1>
      <p class="admin-subtitle">Secure administrative access</p>
    </div>
    
    <% 
    String errorMessage = (String) request.getAttribute("errorMessage");
    if (errorMessage != null) { 
    %>
        <div class="admin-alert admin-alert-error">
            <i class="fas fa-exclamation-triangle"></i>
            <span><%= errorMessage %></span>
        </div>
    <% } %>
    
    <form action="admin" method="post" class="admin-form" id="adminForm">
      <div class="admin-form-group">
        <input type="text" name="username" class="admin-input" placeholder="Administrator Username" required>
        <i class="fas fa-user-tie admin-icon"></i>
      </div>
      
      <div class="admin-form-group">
        <input type="password" name="password" class="admin-input" placeholder="Secure Password" required>
        <i class="fas fa-key admin-icon"></i>
      </div>
      
      <button type="submit" class="admin-button">
        <i class="fas fa-sign-in-alt"></i>
        Access Portal
      </button>
    </form>
    
    <div class="admin-footer">
      <p class="footer-text">&copy; 2024 TouristDestination. Authorized personnel only.</p>
      <a href="Login.jsp" class="back-link">
        <i class="fas fa-arrow-left"></i>
        Back to User Login
      </a>
    </div>
  </div>

  <script>
  // Enhanced scroll behavior
  document.documentElement.style.scrollBehavior = 'smooth';
  
  document.addEventListener('DOMContentLoaded', function() {
    const adminForm = document.getElementById('adminForm');
    const inputs = document.querySelectorAll('.admin-input');
    
    inputs.forEach(input => {
      input.addEventListener('focus', function() {
        this.parentElement.classList.add('focused');
      });
    });
    
    adminForm.addEventListener('submit', function() {
      const button = this.querySelector('.admin-button');
      button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Authenticating...';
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
  </script>
</body>
</html>
