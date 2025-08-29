<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.util.Properties" %>
<jsp:include page="Navigation.jsp"/>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
<title>Book Your Dream Destination - TouristDestination</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/responsive-framework.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/premium-style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Premium Multi-Step Booking Form Styles */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
  min-height: 100vh;
  padding: clamp(1rem, 3vw, 2rem) clamp(0.5rem, 2vw, 1rem);
  color: #1e293b;
  font-size: clamp(0.9rem, 2vw, 1rem);
}

/* Booking Container */
.booking-container {
  max-width: clamp(320px, 90vw, 1000px);
  margin: 0 auto;
  background: white;
  border-radius: clamp(16px, 3vw, 24px);
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.1);
  overflow: hidden;
  position: relative;
  border: 1px solid rgba(255, 255, 255, 0.2);
}

/* Header Section */
.booking-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: clamp(2rem, 6vw, 3rem) clamp(1rem, 4vw, 2rem);
  text-align: center;
  position: relative;
  overflow: hidden;
}

.booking-header::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: url('Assets/paris1.jpg') center/cover;
  opacity: 0.1;
  z-index: 0;
}

.booking-header > * {
  position: relative;
  z-index: 1;
}

.booking-title {
  font-size: clamp(1.8rem, 5vw, 2.5rem);
  font-weight: 700;
  margin-bottom: clamp(0.8rem, 2vw, 1rem);
  animation: fadeInUp 0.8s ease-out;
  line-height: 1.2;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: clamp(0.5rem, 2vw, 1rem);
  flex-wrap: wrap;
}

.booking-subtitle {
  font-size: clamp(1rem, 2.5vw, 1.2rem);
  opacity: 0.9;
  animation: fadeInUp 0.8s ease-out 0.2s both;
  line-height: 1.4;
  max-width: 600px;
  margin: 0 auto;
}

/* Progress Steps */
.progress-container {
  background: rgba(255, 255, 255, 0.95);
  padding: clamp(1.5rem, 4vw, 2rem);
  border-bottom: 1px solid rgba(0, 0, 0, 0.1);
}

.progress-steps {
  display: flex;
  justify-content: space-between;
  align-items: center;
  max-width: clamp(300px, 80vw, 600px);
  margin: 0 auto;
  position: relative;
  gap: clamp(0.5rem, 2vw, 1rem);
}

.progress-line {
  position: absolute;
  top: 20px;
  left: 0;
  right: 0;
  height: 4px;
  background: #e2e8f0;
  border-radius: 2px;
  z-index: 1;
}

.progress-line-fill {
  height: 100%;
  background: linear-gradient(90deg, #667eea, #764ba2);
  border-radius: 2px;
  transition: width 0.5s ease;
  width: 0%;
}

.step {
  display: flex;
  flex-direction: column;
  align-items: center;
  position: relative;
  z-index: 2;
}

.step-circle {
  width: clamp(35px, 8vw, 40px);
  height: clamp(35px, 8vw, 40px);
  border-radius: 50%;
  background: #e2e8f0;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 600;
  color: #64748b;
  border: 3px solid #e2e8f0;
  transition: all 0.3s ease;
  margin-bottom: clamp(0.3rem, 1vw, 0.5rem);
  font-size: clamp(0.8rem, 2vw, 1rem);
  min-width: 35px;
  min-height: 35px;
}

.step.active .step-circle {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  border-color: #667eea;
  transform: scale(1.1);
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.step.completed .step-circle {
  background: linear-gradient(135deg, #22c55e, #16a34a);
  color: white;
  border-color: #22c55e;
}

.step-label {
  font-size: clamp(0.7rem, 1.8vw, 0.875rem);
  font-weight: 500;
  color: #64748b;
  text-align: center;
  transition: color 0.3s ease;
  line-height: 1.2;
  max-width: 80px;
  word-wrap: break-word;
}

.step.active .step-label {
  color: #667eea;
  font-weight: 600;
}

/* Form Steps */
.form-container {
  padding: clamp(2rem, 5vw, 3rem) clamp(1rem, 4vw, 2rem);
}

.form-step {
  display: none;
  animation: fadeInRight 0.5s ease-out;
}

.form-step.active {
  display: block;
}

.step-title {
  font-size: clamp(1.4rem, 4vw, 1.8rem);
  font-weight: 600;
  color: #1e293b;
  margin-bottom: clamp(0.4rem, 1vw, 0.5rem);
  line-height: 1.2;
}

.step-description {
  color: #64748b;
  margin-bottom: clamp(1.5rem, 4vw, 2rem);
  font-size: clamp(0.9rem, 2vw, 1rem);
  line-height: 1.5;
}

/* Form Grid */
.form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: clamp(1rem, 3vw, 1.5rem);
  margin-bottom: clamp(1.5rem, 4vw, 2rem);
}

@media (max-width: 768px) {
  .form-grid {
    grid-template-columns: 1fr;
    gap: 1rem;
  }
}

@media (max-width: 480px) {
  .form-grid {
    gap: 0.8rem;
  }
}

.form-group {
  display: flex;
  flex-direction: column;
}

.form-label {
  font-weight: 600;
  color: #374151;
  margin-bottom: clamp(0.4rem, 1vw, 0.5rem);
  display: flex;
  align-items: center;
  gap: clamp(0.3rem, 1vw, 0.5rem);
  font-size: clamp(0.85rem, 2vw, 0.9rem);
}

.form-label i {
  color: #667eea;
  font-size: 0.9rem;
}

.form-input, .form-select, .form-textarea {
  padding: clamp(0.8rem, 2.5vw, 1rem);
  border: 2px solid #e5e7eb;
  border-radius: clamp(8px, 2vw, 12px);
  font-size: clamp(0.9rem, 2vw, 1rem);
  font-family: 'Poppins', sans-serif;
  transition: all 0.3s ease;
  background: white;
  min-height: 44px; /* Touch-friendly minimum */
  width: 100%;
}

.form-input:focus, .form-select:focus, .form-textarea:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
  transform: translateY(-2px);
}

.form-textarea {
  resize: vertical;
  min-height: 120px;
}

/* Special Input Styles */
.date-input {
  position: relative;
}

.date-input input {
  padding-right: clamp(2.5rem, 6vw, 3rem);
}

.date-input::before {
  content: '\f073';
  font-family: 'Font Awesome 6 Free';
  font-weight: 900;
  position: absolute;
  right: clamp(0.8rem, 2vw, 1rem);
  top: 50%;
  transform: translateY(-50%);
  color: #667eea;
  pointer-events: none;
  z-index: 1;
  font-size: clamp(0.9rem, 2vw, 1rem);
}

/* Selection Cards */
.selection-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  gap: clamp(0.8rem, 2vw, 1rem);
  margin-bottom: clamp(1.5rem, 4vw, 2rem);
}

@media (max-width: 640px) {
  .selection-grid {
    grid-template-columns: repeat(2, 1fr);
  }
}

@media (max-width: 480px) {
  .selection-grid {
    grid-template-columns: 1fr;
    gap: 0.8rem;
  }
}

.selection-card {
  border: 2px solid #e5e7eb;
  border-radius: clamp(8px, 2vw, 12px);
  padding: clamp(1rem, 3vw, 1.5rem);
  text-align: center;
  cursor: pointer;
  transition: all 0.3s ease;
  background: white;
  position: relative;
  overflow: hidden;
  min-height: 120px;
  display: flex;
  flex-direction: column;
  justify-content: center;
  align-items: center;
}

.selection-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.1), transparent);
  transition: left 0.5s ease;
}

.selection-card:hover::before {
  left: 100%;
}

.selection-card:hover {
  border-color: #667eea;
  transform: translateY(-4px);
  box-shadow: 0 15px 35px rgba(102, 126, 234, 0.15);
}

.selection-card.selected {
  border-color: #667eea;
  background: rgba(102, 126, 234, 0.05);
  transform: translateY(-2px);
}

.selection-icon {
  font-size: clamp(2rem, 5vw, 2.5rem);
  color: #667eea;
  margin-bottom: clamp(0.8rem, 2vw, 1rem);
}

.selection-title {
  font-weight: 600;
  color: #1e293b;
  margin-bottom: clamp(0.4rem, 1vw, 0.5rem);
  font-size: clamp(0.9rem, 2vw, 1rem);
  line-height: 1.2;
}

.selection-description {
  font-size: clamp(0.75rem, 1.8vw, 0.875rem);
  color: #64748b;
  line-height: 1.3;
}

/* Navigation Buttons */
.form-navigation {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-top: clamp(2rem, 6vw, 3rem);
  padding-top: clamp(1.5rem, 4vw, 2rem);
  border-top: 1px solid #e5e7eb;
  gap: clamp(1rem, 3vw, 2rem);
}

@media (max-width: 640px) {
  .form-navigation {
    flex-direction: column;
    gap: 1rem;
  }
}

@media (max-width: 480px) {
  .form-navigation {
    gap: 0.8rem;
  }
}

.btn-nav {
  padding: clamp(0.8rem, 2.5vw, 1rem) clamp(1.5rem, 4vw, 2rem);
  border: none;
  border-radius: clamp(8px, 2vw, 12px);
  font-family: 'Poppins', sans-serif;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: clamp(0.4rem, 1vw, 0.5rem);
  position: relative;
  overflow: hidden;
  font-size: clamp(0.9rem, 2vw, 1rem);
  min-height: 48px; /* Touch-friendly minimum */
  min-width: 120px;
}

.btn-prev {
  background: #f8fafc;
  color: #64748b;
  border: 2px solid #e5e7eb;
}

.btn-prev:hover {
  background: #e5e7eb;
  color: #374151;
  transform: translateY(-2px);
}

.btn-next, .btn-submit {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  border: 2px solid transparent;
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.btn-next:hover, .btn-submit:hover {
  transform: translateY(-2px);
  box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
}

/* Loading State */
.btn-loading {
  pointer-events: none;
  opacity: 0.8;
}

.btn-loading::after {
  content: '';
  position: absolute;
  width: 20px;
  height: 20px;
  border: 2px solid transparent;
  border-top: 2px solid white;
  border-radius: 50%;
  right: 1rem;
  animation: spin 1s linear infinite;
}

/* Enhanced Mobile Responsiveness */
@media (max-width: 768px) {
  .booking-container {
    margin: 0.5rem;
    border-radius: 16px;
  }
  
  .booking-header {
    padding: 1.5rem 1rem;
  }
  
  .booking-title {
    font-size: 1.8rem;
    flex-direction: column;
    gap: 0.5rem;
  }
  
  .progress-container {
    padding: 1.2rem;
  }
  
  .progress-steps {
    max-width: 100%;
  }
  
  .step-label {
    font-size: 0.7rem;
    max-width: 60px;
  }
  
  .form-container {
    padding: 1.5rem 1rem;
  }
  
  .form-grid {
    grid-template-columns: 1fr;
    gap: 1rem;
  }
  
  .selection-grid {
    grid-template-columns: 1fr;
  }
  
  .form-navigation {
    flex-direction: column;
    gap: 1rem;
  }
  
  .btn-nav {
    width: 100%;
    justify-content: center;
  }
  
  .step-title {
    font-size: 1.4rem;
    text-align: center;
  }
  
  .step-description {
    text-align: center;
    margin-bottom: 1.5rem;
  }
}

@media (max-width: 480px) {
  body {
    padding: 0.5rem 0.25rem;
  }
  
  .booking-container {
    margin: 0.25rem;
    border-radius: 12px;
  }
  
  .booking-header {
    padding: 1.2rem 0.8rem;
  }
  
  .booking-title {
    font-size: 1.6rem;
  }
  
  .booking-subtitle {
    font-size: 0.95rem;
  }
  
  .progress-container {
    padding: 1rem 0.8rem;
  }
  
  .progress-steps {
    gap: 0.3rem;
  }
  
  .step-circle {
    width: 32px;
    height: 32px;
    font-size: 0.8rem;
    margin-bottom: 0.3rem;
  }
  
  .step-label {
    font-size: 0.65rem;
    max-width: 50px;
  }
  
  .form-container {
    padding: 1.2rem 0.8rem;
  }
  
  .form-input, .form-select, .form-textarea {
    padding: 0.8rem;
    font-size: 16px; /* Prevents zoom on iOS */
    border-radius: 8px;
  }
  
  .selection-card {
    padding: 1rem;
    min-height: 100px;
    border-radius: 8px;
  }
  
  .selection-icon {
    font-size: 1.8rem;
    margin-bottom: 0.6rem;
  }
  
  .selection-title {
    font-size: 0.85rem;
  }
  
  .selection-description {
    font-size: 0.7rem;
  }
  
  .btn-nav {
    padding: 0.9rem 1.2rem;
    font-size: 0.9rem;
    min-height: 44px;
    border-radius: 8px;
  }
  
  .form-navigation {
    margin-top: 1.5rem;
    padding-top: 1.2rem;
  }
}

@media (max-width: 360px) {
  .booking-title {
    font-size: 1.4rem;
  }
  
  .booking-subtitle {
    font-size: 0.9rem;
  }
  
  .step-title {
    font-size: 1.2rem;
  }
  
  .step-description {
    font-size: 0.85rem;
  }
  
  .progress-steps {
    gap: 0.2rem;
  }
  
  .step-circle {
    width: 28px;
    height: 28px;
    font-size: 0.75rem;
  }
  
  .step-label {
    font-size: 0.6rem;
    max-width: 45px;
  }
}

/* Touch and Hover Interactions */
@media (hover: none) {
  .selection-card:hover {
    transform: none;
  }
  
  .btn-nav:hover {
    transform: none;
  }
  
  .selection-card:active {
    transform: scale(0.98);
    transition: transform 0.1s ease;
  }
  
  .btn-nav:active {
    transform: scale(0.98);
    transition: transform 0.1s ease;
  }
}

/* Improved Focus States for Accessibility */
.form-input:focus, .form-select:focus, .form-textarea:focus {
  outline: 2px solid #667eea;
  outline-offset: 2px;
}

.btn-nav:focus {
  outline: 2px solid #667eea;
  outline-offset: 2px;
}

.selection-card:focus {
  outline: 2px solid #667eea;
  outline-offset: 2px;
}

/* Loading States */
.btn-nav:disabled {
  opacity: 0.7;
  cursor: not-allowed;
  transform: none !important;
}

/* Validation Styles */
.form-input.error, .form-select.error {
  border-color: #ef4444;
  background-color: #fef2f2;
}

.error-message {
  color: #ef4444;
  font-size: 0.875rem;
  margin-top: 0.25rem;
  display: flex;
  align-items: center;
  gap: 0.25rem;
}

.success-message {
  color: #22c55e;
  font-size: 0.875rem;
  margin-top: 0.25rem;
  display: flex;
  align-items: center;
  gap: 0.25rem;
}

/* Alert Styles */
.alert {
  padding: 1rem 1.25rem;
  border-radius: 12px;
  margin-bottom: 1rem;
  display: flex;
  align-items: center;
  gap: 0.75rem;
  font-weight: 500;
  animation: slideInDown 0.3s ease-out;
}

.alert-error {
  background: linear-gradient(135deg, rgba(239, 68, 68, 0.1), rgba(220, 38, 38, 0.05));
  border: 1px solid rgba(239, 68, 68, 0.2);
  color: #dc2626;
}

.alert-success {
  background: linear-gradient(135deg, rgba(34, 197, 94, 0.1), rgba(22, 163, 74, 0.05));
  border: 1px solid rgba(34, 197, 94, 0.2);
  color: #16a34a;
}

@keyframes slideInDown {
  from {
    opacity: 0;
    transform: translateY(-20px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

@keyframes fadeInRight {
  from {
    opacity: 0;
    transform: translateX(30px);
  }
  to {
    opacity: 1;
    transform: translateX(0);
  }
}

</style>
</head>
<body>
    <div class="booking-container">
        <!-- Header Section -->
        <div class="booking-header">
            <h1 class="booking-title">
                <i class="fas fa-plane-departure"></i>
                Book Your Adventure
            </h1>
            <p class="booking-subtitle">Create unforgettable memories with our premium booking experience</p>
        </div>
        
        <!-- Progress Steps -->
        <div class="progress-container">
            <div class="progress-steps">
                <div class="progress-line">
                    <div class="progress-line-fill" id="progressFill"></div>
                </div>
                <div class="step active" data-step="1">
                    <div class="step-circle">1</div>
                    <div class="step-label">Personal Info</div>
                </div>
                <div class="step" data-step="2">
                    <div class="step-circle">2</div>
                    <div class="step-label">Travel Details</div>
                </div>
                <div class="step" data-step="3">
                    <div class="step-circle">3</div>
                    <div class="step-label">Preferences</div>
                </div>
                <div class="step" data-step="4">
                    <div class="step-circle">4</div>
                    <div class="step-label">Confirmation</div>
                </div>
            </div>
        </div>
        
        <!-- Form Container -->
        <div class="form-container">
            <!-- Display server-side error messages -->
            <% 
            String errorMessage = (String) request.getAttribute("errorMessage");
            if (errorMessage != null) { 
            %>
                <div class="alert alert-error" style="margin-bottom: 1.5rem;">
                    <i class="fas fa-exclamation-triangle"></i>
                    <span><%= errorMessage %></span>
                </div>
            <% } %>
            
            <form action="booking" method="post" id="bookingForm">
                
                <!-- Step 1: Personal Information -->
                <div class="form-step active" id="step1">
                    <h2 class="step-title">Personal Information</h2>
                    <p class="step-description">Tell us about yourself to personalize your travel experience</p>
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-user"></i> First Name</label>
                            <input type="text" id="firstName" name="firstName" class="form-input" placeholder="Enter your first name" required>
                            <div class="error-message" id="firstNameError"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-user"></i> Last Name</label>
                            <input type="text" id="lastName" name="lastName" class="form-input" placeholder="Enter your last name" required>
                            <div class="error-message" id="lastNameError"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-calendar-alt"></i> Date of Journey</label>
                            <div class="date-input">
                                <input type="date" id="dob" name="dob" class="form-input" required>
                            </div>
                            <div class="error-message" id="dobError"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-venus-mars"></i> Gender</label>
                            <select id="gender" name="gender" class="form-select" required>
                                <option value="">Select Gender</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                            <div class="error-message" id="genderError"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-mobile-alt"></i> Mobile Number</label>
                            <input type="tel" id="mobile" name="mobile" class="form-input" placeholder="+1 (555) 123-4567" required>
                            <div class="error-message" id="mobileError"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-envelope"></i> Email Address</label>
                            <input type="email" id="email" name="email" class="form-input" placeholder="your@email.com" required>
                            <div class="error-message" id="emailError"></div>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label"><i class="fas fa-map-marker-alt"></i> Address</label>
                        <textarea id="address" name="address" class="form-textarea" placeholder="Enter your full address" required></textarea>
                        <div class="error-message" id="addressError"></div>
                    </div>
                </div>
                
                <!-- Step 2: Travel Details -->
                <div class="form-step" id="step2">
                    <h2 class="step-title">Travel Details</h2>
                    <p class="step-description">Choose your departure and destination locations</p>
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-flag"></i> Source Country</label>
                            <select id="country" name="country" class="form-select" onchange="populateStates()">
                                <option value="">Select Country (Optional)</option>
                            </select>
                            <div class="error-message" id="countryError"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-map"></i> Source State</label>
                            <select id="state" name="state" class="form-select" onchange="populateCities()" style="display: none;">
                                <option value="">Select State</option>
                            </select>
                            <div class="error-message" id="stateError"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-city"></i> Source City</label>
                            <select id="city" name="city" class="form-select" style="display: none;">
                                <option value="">Select City</option>
                            </select>
                            <div class="error-message" id="cityError"></div>
                        </div>
                    </div>
                    
                    <h3 style="margin: 2rem 0 1rem; color: #667eea;"><i class="fas fa-map-marked-alt"></i> Destination</h3>
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-flag"></i> Destination Country</label>
                            <select id="country1" name="country1" class="form-select" onchange="populateDestStates()" required>
                                <option value="">Select Country</option>
                                <option value="Australia">Australia</option>
                                <option value="United Kingdom">United Kingdom</option>
                                <option value="Indonesia">Indonesia</option>
                                <option value="China">China</option>
                                <option value="India">India</option>
                            </select>
                            <div class="error-message" id="country1Error"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-map"></i> Destination State</label>
                            <select id="state1" name="state1" class="form-select" onchange="populateDestCities()" style="display: none;" required>
                                <option value="">Select State</option>
                            </select>
                            <div class="error-message" id="state1Error"></div>
                        </div>
                        
                        <div class="form-group">
                            <label class="form-label"><i class="fas fa-city"></i> Destination City</label>
                            <select id="city1" name="city1" class="form-select" style="display: none;" required>
                                <option value="">Select City</option>
                            </select>
                            <div class="error-message" id="city1Error"></div>
                        </div>
                    </div>
                </div>
                
                <!-- Step 3: Preferences -->
                <div class="form-step" id="step3">
                    <h2 class="step-title">Travel Preferences</h2>
                    <p class="step-description">Select your preferred transportation and accommodation</p>
                    
                    <h3 style="margin-bottom: 1rem; color: #667eea;"><i class="fas fa-plane"></i> Transportation</h3>
                    <div class="selection-grid">
                        <div class="selection-card" data-value="Ship">
                            <div class="selection-icon"><i class="fas fa-ship"></i></div>
                            <div class="selection-title">Cruise Ship</div>
                            <div class="selection-description">Luxury ocean travel with entertainment</div>
                        </div>
                        <div class="selection-card" data-value="Airplane">
                            <div class="selection-icon"><i class="fas fa-plane"></i></div>
                            <div class="selection-title">Commercial Flight</div>
                            <div class="selection-description">Fast and convenient air travel</div>
                        </div>
                        <div class="selection-card" data-value="Private Jet">
                            <div class="selection-icon"><i class="fas fa-fighter-jet"></i></div>
                            <div class="selection-title">Private Jet</div>
                            <div class="selection-description">Ultimate luxury and privacy</div>
                        </div>
                        <div class="selection-card" data-value="Bus">
                            <div class="selection-icon"><i class="fas fa-bus"></i></div>
                            <div class="selection-title">Luxury Coach</div>
                            <div class="selection-description">Comfortable ground transportation</div>
                        </div>
                    </div>
                    <input type="hidden" id="transportationType" name="transportationType" required>
                    <div class="error-message" id="transportationError"></div>
                    
                    <h3 style="margin: 2rem 0 1rem; color: #667eea;"><i class="fas fa-bed"></i> Accommodation</h3>
                    <div class="selection-grid">
                        <div class="selection-card" data-value="Hotel">
                            <div class="selection-icon"><i class="fas fa-hotel"></i></div>
                            <div class="selection-title">Luxury Hotel</div>
                            <div class="selection-description">5-star service and amenities</div>
                        </div>
                        <div class="selection-card" data-value="Villa">
                            <div class="selection-icon"><i class="fas fa-home"></i></div>
                            <div class="selection-title">Private Villa</div>
                            <div class="selection-description">Exclusive home away from home</div>
                        </div>
                        <div class="selection-card" data-value="Apartment">
                            <div class="selection-icon"><i class="fas fa-building"></i></div>
                            <div class="selection-title">Serviced Apartment</div>
                            <div class="selection-description">Modern living with flexibility</div>
                        </div>
                        <div class="selection-card" data-value="Hostel">
                            <div class="selection-icon"><i class="fas fa-bed"></i></div>
                            <div class="selection-title">Boutique Hostel</div>
                            <div class="selection-description">Social and budget-friendly</div>
                        </div>
                    </div>
                    <input type="hidden" id="accommodationType" name="accommodationType" required>
                    <div class="error-message" id="accommodationError"></div>
                </div>
                
                <!-- Step 4: Confirmation -->
                <div class="form-step" id="step4">
                    <h2 class="step-title">Booking Confirmation</h2>
                    <p class="step-description">Review your booking details before submission</p>
                    
                    <div class="booking-summary" id="bookingSummary">
                        <!-- Summary will be populated by JavaScript -->
                    </div>
                </div>
                
                <!-- Navigation Buttons -->
                <div class="form-navigation">
                    <button type="button" class="btn-nav btn-prev" id="prevBtn" onclick="changeStep(-1)">
                        <i class="fas fa-arrow-left"></i> Previous
                    </button>
                    
                    <button type="button" class="btn-nav btn-next" id="nextBtn" onclick="changeStep(1)">
                        Next <i class="fas fa-arrow-right"></i>
                    </button>
                    
                    <button type="submit" class="btn-nav btn-submit" id="submitBtn" style="display: none;">
                        <i class="fas fa-check"></i> Confirm Booking
                    </button>
                </div>
                
            </form>
        </div>
    </div>
    
    <script type="text/javascript" src="CascadingDropDown.js?v=1.1"></script>
    <script type="text/javascript" src="CascadingDropdownDest.js?v=1.1"></script>
    
    <script>
    // Multi-step form functionality - Isolated scope to prevent conflicts
    (function() {
        'use strict';
        
        // Protected currentStep variable with getter/setter
        let _currentStep = 1;
        const totalSteps = 4;
        
        // Safe currentStep getter
        Object.defineProperty(window, 'currentStep', {
            get: function() {
                if (typeof _currentStep === 'undefined' || _currentStep === null || _currentStep === '' || isNaN(_currentStep)) {
                    console.warn('currentStep corrupted, resetting to 1. Was:', _currentStep);
                    _currentStep = 1;
                }
                return parseInt(_currentStep, 10);
            },
            set: function(value) {
                const newValue = parseInt(value, 10);
                if (isNaN(newValue) || newValue < 1 || newValue > totalSteps) {
                    console.warn('Invalid currentStep assignment attempted:', value, 'Keeping current:', _currentStep);
                    return;
                }
                console.log('currentStep changed from', _currentStep, 'to', newValue);
                _currentStep = newValue;
            },
            configurable: false,
            enumerable: true
        });
        
        // Initialize form
        document.addEventListener('DOMContentLoaded', function() {
            console.log('DOM Content Loaded - Initializing booking form...');
            
            // Ensure currentStep is properly initialized (this will use the setter)
            window.currentStep = 1;
            console.log('currentStep initialized to:', window.currentStep);
            
            // Initialize immediately without delay
            try {
                updateProgress();
                setupSelectionCards();
                setupValidation();
                
                // Initialize source country dropdown
                if (typeof populateCountries === 'function') {
                    populateCountries();
                } else {
                    console.warn('populateCountries function not available');
                }
                
                // Set minimum date to today for date of journey
                const dobInput = document.getElementById('dob');
                if (dobInput) {
                    const today = new Date().toISOString().split('T')[0];
                    dobInput.setAttribute('min', today);
                }
                
                console.log('Booking form initialized successfully');
            } catch (error) {
                console.error('Error initializing booking form:', error);
            }
        });
    
        // Change step function
        function changeStep(direction) {
            console.log('=== CHANGE STEP CALLED ===');
            
            // Get current step value using the protected getter
            const current = window.currentStep;
            console.log('Direction:', direction, 'Current Step:', current);
            
            // For forward navigation, validate current step
            if (direction === 1) {
                console.log('Moving forward - validating current step...');
                if (!validateCurrentStep()) {
                    console.log('Validation failed, staying on current step');
                    return false;
                }
                console.log('Validation passed, proceeding to next step');
            }
            
            const newStep = current + direction;
            
            if (newStep < 1 || newStep > totalSteps) {
                console.log('Invalid step number:', newStep, 'Valid range: 1 -', totalSteps);
                return false;
            }
            
            console.log('Moving from step', current, 'to step', newStep);
            
            // Hide current step
            const currentStepElement = document.getElementById('step' + current);
            if (currentStepElement) {
                currentStepElement.classList.remove('active');
                console.log('Hid step', current);
            } else {
                console.warn('Current step element not found:', 'step' + current);
            }
            
            // Update current step using the protected setter
            window.currentStep = newStep;
            
            // Show new step
            const newStepElement = document.getElementById('step' + window.currentStep);
            if (newStepElement) {
                newStepElement.classList.add('active');
                console.log('Showed step', window.currentStep);
            } else {
                console.warn('New step element not found:', 'step' + window.currentStep);
            }
            
            // Update UI
            updateProgress();
            updateNavigation();
            
            // Generate summary if on confirmation step
            if (window.currentStep === 4) {
                console.log('Generating booking summary for step 4');
                generateBookingSummary();
            }
            
            // Scroll to top
            try {
                const bookingContainer = document.querySelector('.booking-container');
                if (bookingContainer) {
                    bookingContainer.scrollIntoView({ 
                        behavior: 'smooth', 
                        block: 'start' 
                    });
                }
            } catch (error) {
                console.warn('Scroll error:', error);
            }
            
            console.log('=== STEP CHANGE COMPLETED ===');
            return true;
        }
    
    // Update progress bar and steps
    function updateProgress() {
        try {
            const current = window.currentStep;
            console.log('Updating progress for step:', current);
            
            const progressFill = document.getElementById('progressFill');
            const steps = document.querySelectorAll('.step');
            
            if (!progressFill || !steps.length) {
                console.warn('Progress elements not found');
                return;
            }
            
            // Update progress bar
            const progressPercentage = ((current - 1) / (totalSteps - 1)) * 100;
            progressFill.style.width = progressPercentage + '%';
            
            // Update step states
            steps.forEach((step, index) => {
                const stepNumber = index + 1;
                step.classList.remove('active', 'completed');
                
                const stepCircle = step.querySelector('.step-circle');
                if (!stepCircle) return;
                
                if (stepNumber < current) {
                    step.classList.add('completed');
                    stepCircle.innerHTML = '<i class="fas fa-check"></i>';
                } else if (stepNumber === current) {
                    step.classList.add('active');
                    stepCircle.innerHTML = stepNumber;
                } else {
                    stepCircle.innerHTML = stepNumber;
                }
            });
        } catch (error) {
            console.error('Error updating progress:', error);
        }
    }
    
    // Update navigation buttons
    function updateNavigation() {
        try {
            const current = window.currentStep;
            const prevBtn = document.getElementById('prevBtn');
            const nextBtn = document.getElementById('nextBtn');
            const submitBtn = document.getElementById('submitBtn');
            
            if (!prevBtn || !nextBtn || !submitBtn) {
                console.warn('Navigation buttons not found');
                return;
            }
            
            // Previous button
            prevBtn.style.display = current === 1 ? 'none' : 'flex';
            
            // Next/Submit buttons
            if (current === totalSteps) {
                nextBtn.style.display = 'none';
                submitBtn.style.display = 'flex';
            } else {
                nextBtn.style.display = 'flex';
                submitBtn.style.display = 'none';
            }
        } catch (error) {
            console.error('Error updating navigation:', error);
        }
    }
    
    // Setup selection cards
    function setupSelectionCards() {
        try {
            const selectionCards = document.querySelectorAll('.selection-card');
            
            if (!selectionCards.length) {
                console.warn('No selection cards found');
                return;
            }
            
            selectionCards.forEach(card => {
                card.addEventListener('click', function() {
                    try {
                        const container = this.closest('.form-step');
                        if (!container) return;
                        
                        // Find the immediate parent selection-grid for this card
                        const selectionGrid = this.closest('.selection-grid');
                        if (!selectionGrid) return;
                        
                        // Only remove selected class from cards in the SAME selection-grid
                        const siblingCards = selectionGrid.querySelectorAll('.selection-card');
                        siblingCards.forEach(c => c.classList.remove('selected'));
                        
                        // Add selected class to clicked card
                        this.classList.add('selected');
                        
                        // Update appropriate hidden input value based on which section this card belongs to
                        const value = this.getAttribute('data-value');
                        
                        // Check if this selection grid is for transportation (has transportationType input nearby)
                        const nextElement = selectionGrid.nextElementSibling;
                        const isTransportationGrid = nextElement && nextElement.id === 'transportationType';
                        
                        // Check if this selection grid is for accommodation (has accommodationType input nearby)
                        const isAccommodationGrid = nextElement && nextElement.id === 'accommodationType';
                        
                        if (isTransportationGrid && value) {
                            const transportationInput = container.querySelector('#transportationType');
                            if (transportationInput) {
                                transportationInput.value = value;
                                console.log('Transportation selected:', value);
                                // Clear any previous error
                                const errorElement = container.querySelector('#transportationError');
                                if (errorElement) errorElement.textContent = '';
                            }
                        } else if (isAccommodationGrid && value) {
                            const accommodationInput = container.querySelector('#accommodationType');
                            if (accommodationInput) {
                                accommodationInput.value = value;
                                console.log('Accommodation selected:', value);
                                // Clear any previous error
                                const errorElement = container.querySelector('#accommodationError');
                                if (errorElement) errorElement.textContent = '';
                            }
                        }
                    } catch (error) {
                        console.error('Error handling selection card click:', error);
                    }
                });
            });
        } catch (error) {
            console.error('Error setting up selection cards:', error);
        }
    }
    
        // Validation functions
        function validateCurrentStep() {
            const current = window.currentStep;
            console.log('=== VALIDATING STEP', current, '===');
            console.log('currentStep type:', typeof current, 'isNaN:', isNaN(current));
            
            console.log('Using currentStep:', current, 'Type:', typeof current);
            
            // Build the step ID using multiple methods to ensure it works
            const stepId1 = `step${current}`;
            const stepId2 = 'step' + current;
            const stepId3 = 'step' + String(current);
            
            console.log('Template literal stepId:', stepId1);
            console.log('String concat stepId:', stepId2);
            console.log('String() concat stepId:', stepId3);
            
            // Try each method
            let step = document.getElementById(stepId1);
            if (!step) {
                step = document.getElementById(stepId2);
                console.log('Fallback to string concatenation');
            }
            if (!step) {
                step = document.getElementById(stepId3);
                console.log('Fallback to String() concatenation');
            }
            
            if (!step) {
                console.warn(`Step not found with any method. IDs tried: ${stepId1}, ${stepId2}, ${stepId3}`);
                // Check if any step elements exist at all
                const allSteps = document.querySelectorAll('[id^="step"]');
                console.log('Available step elements:', Array.from(allSteps).map(s => s.id));
                
                // As a last resort, try to find step1 directly
                if (current === 1) {
                    step = document.getElementById('step1');
                    if (step) {
                        console.log('Found step1 using direct ID lookup');
                    }
                }
                
                if (!step) {
                    return false;
                }
            } else {
                console.log('Successfully found step element:', step.id);
            }
            
            const inputs = step.querySelectorAll('input[required], select[required], textarea[required]');
            console.log('Found inputs for validation:', inputs.length);
            let isValid = true;
            
            inputs.forEach((input, index) => {
                console.log(`Input ${index + 1}:`, {
                    id: input.id,
                    type: input.type,
                    value: input.value,
                    required: input.required,
                    tagName: input.tagName
                });
                
                const errorElement = document.getElementById(input.id + 'Error');
                
                // Handle different input types
                if (input.type === 'hidden') {
                    // Special handling for selection cards (transportation/accommodation)
                    if (!input.value || input.value.trim() === '') {
                        console.log('Hidden input empty:', input.id);
                        const errorSelector = input.id === 'transportationType' ? '#transportationError' : '#accommodationError';
                        const specificErrorElement = step.querySelector(errorSelector);
                        if (specificErrorElement) {
                            specificErrorElement.innerHTML = '<i class="fas fa-exclamation-circle"></i> Please make a selection';
                        }
                        isValid = false;
                    } else {
                        // Clear error for hidden inputs
                        const errorSelector = input.id === 'transportationType' ? '#transportationError' : '#accommodationError';
                        const specificErrorElement = step.querySelector(errorSelector);
                        if (specificErrorElement) {
                            specificErrorElement.textContent = '';
                        }
                    }
                } else if (input.tagName === 'SELECT') {
                    // Handle select dropdowns - allow optional source location fields
                    if (input.id && (input.id === 'country' || input.id === 'state' || input.id === 'city')) {
                        // Source location fields are optional, skip validation
                        clearError(input, errorElement);
                    } else if (!input.value || input.value.trim() === '' || input.value === '-select-') {
                        console.log('Required select empty:', input.id, 'value:', input.value);
                        showError(input, errorElement, 'Please make a selection');
                        isValid = false;
                    } else {
                        clearError(input, errorElement);
                    }
                } else if (!input.value || input.value.trim() === '') {
                    console.log('Required input empty:', input.id);
                    showError(input, errorElement, 'This field is required');
                    isValid = false;
                } else {
                    clearError(input, errorElement);
                    
                    // Additional validations for filled inputs
                    if (input.type === 'email' && !isValidEmail(input.value)) {
                        console.log('Invalid email:', input.value);
                        showError(input, errorElement, 'Please enter a valid email address');
                        isValid = false;
                    }
                    
                    if (input.type === 'tel' && !isValidPhone(input.value)) {
                        console.log('Invalid phone:', input.value);
                        showError(input, errorElement, 'Please enter a valid phone number');
                        isValid = false;
                    }
                    
                    if (input.type === 'date' && !isValidDate(input.value)) {
                        console.log('Invalid date:', input.value);
                        showError(input, errorElement, 'Please select a future date');
                        isValid = false;
                    }
                }
            });
            
            console.log('=== VALIDATION RESULT FOR STEP', window.currentStep, ':', isValid, '===');
            return isValid;
        }
    
    function showError(input, errorElement, message) {
        input.classList.add('error');
        if (errorElement) {
            errorElement.innerHTML = `<i class="fas fa-exclamation-circle"></i> ${message}`;
        }
    }
    
    function clearError(input, errorElement) {
        input.classList.remove('error');
        if (errorElement) {
            errorElement.textContent = '';
        }
    }
    
    function isValidEmail(email) {
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        return emailRegex.test(email);
    }
    
    function isValidPhone(phone) {
        const phoneRegex = /^[\+]?[0-9\s\-\(\)]{10,}$/;
        return phoneRegex.test(phone);
    }
    
    function isValidDate(dateString) {
        const selectedDate = new Date(dateString);
        const today = new Date();
        today.setHours(0, 0, 0, 0);
        return selectedDate >= today;
    }
    

    // Setup real-time validation
    function setupValidation() {
        const inputs = document.querySelectorAll('input, select');
        
        inputs.forEach(input => {
            input.addEventListener('blur', function() {
                const errorElement = document.getElementById(this.id + 'Error');
                
                if (this.hasAttribute('required') && !this.value.trim()) {
                    showError(this, errorElement, 'This field is required');
                } else {
                    clearError(this, errorElement);
                }
            });
            
            input.addEventListener('input', function() {
                if (this.classList.contains('error')) {
                    const errorElement = document.getElementById(this.id + 'Error');
                    clearError(this, errorElement);
                }
            });
        });
    }
    
    // Generate booking summary
    function generateBookingSummary() {
        console.log('Generating booking summary...');
        const formData = new FormData(document.getElementById('bookingForm'));
        const summaryContainer = document.getElementById('bookingSummary');
        
        if (!summaryContainer) {
            console.error('Summary container not found!');
            return;
        }
        
        // Helper function to get form value safely
        function getFormValue(name, defaultValue = 'Not specified') {
            const value = formData.get(name);
            return value && value.trim() !== '' ? value : defaultValue;
        }
        
        // Get values with fallbacks
        const firstName = getFormValue('firstName');
        const lastName = getFormValue('lastName');
        const email = getFormValue('email');
        const mobile = getFormValue('mobile');
        const dob = getFormValue('dob');
        const gender = getFormValue('gender');
        const address = getFormValue('address');
        
        // Source location
        const srcCountry = getFormValue('country', 'India');
        const srcState = getFormValue('state', 'Maharashtra');
        const srcCity = getFormValue('city', 'Mumbai');
        
        // Destination
        const destCountry = getFormValue('country1');
        const destState = getFormValue('state1');
        const destCity = getFormValue('city1');
        
        // Preferences
        const transport = getFormValue('transportationType');
        const accommodation = getFormValue('accommodationType');
        
        console.log('Form data extracted:', {
            firstName, lastName, email, mobile, dob, gender, address,
            srcCountry, srcState, srcCity,
            destCountry, destState, destCity,
            transport, accommodation
        });
        
        const summary = `
            <div class="summary-card">
                <h3><i class="fas fa-user-circle"></i> Personal Information</h3>
                <div class="summary-row">
                    <span>Name:</span>
                    <span>${firstName} ${lastName}</span>
                </div>
                <div class="summary-row">
                    <span>Email:</span>
                    <span>${email}</span>
                </div>
                <div class="summary-row">
                    <span>Mobile:</span>
                    <span>${mobile}</span>
                </div>
                <div class="summary-row">
                    <span>Gender:</span>
                    <span>${gender}</span>
                </div>
                <div class="summary-row">
                    <span>Journey Date:</span>
                    <span>${dob}</span>
                </div>
                <div class="summary-row">
                    <span>Address:</span>
                    <span>${address}</span>
                </div>
            </div>
            
            <div class="summary-card">
                <h3><i class="fas fa-route"></i> Travel Details</h3>
                <div class="summary-row">
                    <span>From:</span>
                    <span>${srcCity}, ${srcState}, ${srcCountry}</span>
                </div>
                <div class="summary-row">
                    <span>To:</span>
                    <span>${destCity}, ${destState}, ${destCountry}</span>
                </div>
            </div>
            
            <div class="summary-card">
                <h3><i class="fas fa-cog"></i> Preferences</h3>
                <div class="summary-row">
                    <span>Transportation:</span>
                    <span>${transport}</span>
                </div>
                <div class="summary-row">
                    <span>Accommodation:</span>
                    <span>${accommodation}</span>
                </div>
            </div>
        `;
        
        summaryContainer.innerHTML = summary;
        console.log('Booking summary generated successfully');
    }
    
        // Form submission
        const bookingForm = document.getElementById('bookingForm');
        if (bookingForm) {
            bookingForm.addEventListener('submit', function(e) {
                const submitBtn = document.getElementById('submitBtn');
                if (submitBtn) {
                    submitBtn.classList.add('btn-loading');
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
                }
                
                // You can add additional processing here if needed
            });
        }
        
        // Expose functions globally for onclick handlers
        window.changeStep = changeStep;
        
    })(); // End of isolated scope
    </script>
    
    <style>
    .summary-card {
        background: #f8fafc;
        border-radius: clamp(8px, 2vw, 12px);
        padding: clamp(1.2rem, 3vw, 1.5rem);
        margin-bottom: clamp(0.8rem, 2vw, 1rem);
        border-left: 4px solid #667eea;
        border: 1px solid rgba(255, 255, 255, 0.2);
    }
    
    .summary-card h3 {
        color: #667eea;
        margin-bottom: clamp(0.8rem, 2vw, 1rem);
        display: flex;
        align-items: center;
        gap: clamp(0.4rem, 1vw, 0.5rem);
        font-size: clamp(1.1rem, 2.5vw, 1.2rem);
        flex-wrap: wrap;
    }
    
    .summary-row {
        display: flex;
        justify-content: space-between;
        padding: clamp(0.4rem, 1vw, 0.5rem) 0;
        border-bottom: 1px solid #e5e7eb;
        gap: 1rem;
        align-items: flex-start;
    }
    
    .summary-row:last-child {
        border-bottom: none;
    }
    
    .summary-row span:first-child {
        font-weight: 600;
        color: #374151;
        font-size: clamp(0.85rem, 2vw, 0.9rem);
        flex-shrink: 0;
        min-width: 80px;
    }
    
    .summary-row span:last-child {
        color: #64748b;
        font-size: clamp(0.85rem, 2vw, 0.9rem);
        text-align: right;
        word-break: break-word;
    }
    
    @media (max-width: 480px) {
        .summary-card {
            padding: 1rem;
            border-radius: 8px;
        }
        
        .summary-row {
            flex-direction: column;
            gap: 0.2rem;
            padding: 0.6rem 0;
        }
        
        .summary-row span:first-child {
            min-width: auto;
        }
        
        .summary-row span:last-child {
            text-align: left;
            font-weight: 500;
        }
        
        .summary-card h3 {
            font-size: 1rem;
            margin-bottom: 0.8rem;
        }
    }
    </style>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
</body>
</html>