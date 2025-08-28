<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:include page="Navigation.jsp"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Contact Us - TouristDestination</title>
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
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
    background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
    min-height: 100vh;
    color: #1e293b;
    padding-top: clamp(1rem, 3vw, 2rem);
    font-size: clamp(0.9rem, 2vw, 1rem);
}

.contact-hero {
    background: linear-gradient(135deg, 
        rgba(102, 126, 234, 0.9) 0%, 
        rgba(118, 75, 162, 0.8) 100%),
        url('Assets/contact-bg.jpg') center/cover no-repeat;
    color: white;
    padding: clamp(4rem, 8vw, 6rem) clamp(1rem, 4vw, 2rem) clamp(3rem, 6vw, 4rem);
    text-align: center;
    position: relative;
    overflow: hidden;
    margin-bottom: clamp(2rem, 6vw, 4rem);
}

.contact-hero::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: radial-gradient(circle at 30% 70%, 
        rgba(102, 126, 234, 0.3) 0%, 
        transparent 50%);
    pointer-events: none;
}

.hero-content {
    position: relative;
    z-index: 2;
    max-width: 800px;
    margin: 0 auto;
}

.hero-title {
    font-size: clamp(2rem, 6vw, 4rem);
    font-weight: 700;
    margin-bottom: clamp(1rem, 3vw, 1.5rem);
    animation: fadeInUp 1s ease-out;
    line-height: 1.1;
}

.hero-subtitle {
    font-size: clamp(1rem, 2.5vw, 1.4rem);
    opacity: 0.9;
    animation: fadeInUp 1s ease-out 0.3s both;
    line-height: 1.4;
    max-width: 600px;
    margin: 0 auto;
}

.container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 clamp(1rem, 4vw, 2rem) clamp(2rem, 6vw, 4rem);
    display: grid;
    grid-template-columns: 1fr;
    gap: clamp(2rem, 4vw, 4rem);
    align-items: start;
}

@media (min-width: 768px) {
    .container {
        grid-template-columns: 1fr 1fr;
    }
}

.contact-form {
    background: white;
    border-radius: clamp(16px, 3vw, 24px);
    padding: clamp(2rem, 5vw, 3rem);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
    animation: slideInLeft 0.8s ease-out;
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.form-header {
    text-align: center;
    margin-bottom: 2rem;
}

.form-title {
    font-size: clamp(1.4rem, 3vw, 1.75rem);
    font-weight: 600;
    color: #1e293b;
    margin-bottom: clamp(0.4rem, 1vw, 0.5rem);
    line-height: 1.2;
}

.form-subtitle {
    color: #64748b;
    font-size: clamp(0.85rem, 2vw, 0.95rem);
    line-height: 1.4;
}

.form-group {
    margin-bottom: clamp(1.2rem, 3vw, 1.5rem);
    position: relative;
}

.form-label {
    display: block;
    margin-bottom: clamp(0.4rem, 1vw, 0.5rem);
    color: #374151;
    font-weight: 500;
    font-size: clamp(0.85rem, 2vw, 0.9rem);
}

.input-wrapper {
    position: relative;
}

.form-input, .form-textarea {
    width: 100%;
    padding: clamp(0.8rem, 2.5vw, 1rem) clamp(0.8rem, 2.5vw, 1rem) clamp(0.8rem, 2.5vw, 1rem) clamp(2.5rem, 6vw, 3rem);
    background: rgba(248, 250, 252, 0.8);
    border: 2px solid #e2e8f0;
    border-radius: clamp(8px, 2vw, 12px);
    color: #1e293b;
    font-size: clamp(0.9rem, 2vw, 1rem);
    font-family: 'Poppins', sans-serif;
    transition: all 0.3s ease;
    resize: none;
    min-height: 44px; /* Touch-friendly minimum */
}

.form-textarea {
    height: clamp(100px, 20vw, 120px);
    padding-top: clamp(0.8rem, 2.5vw, 1rem);
    min-height: 100px;
}

.form-input:focus, .form-textarea:focus {
    outline: none;
    border-color: #667eea;
    background: rgba(255, 255, 255, 0.9);
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    transform: translateY(-2px);
}

.input-icon {
    position: absolute;
    left: clamp(0.8rem, 2vw, 1rem);
    top: clamp(0.8rem, 2.5vw, 1rem);
    color: #64748b;
    font-size: clamp(1rem, 2vw, 1.1rem);
    transition: all 0.3s ease;
    pointer-events: none;
}

.form-input:focus + .input-icon, .form-textarea:focus + .input-icon {
    color: #667eea;
    transform: scale(1.1);
}

.submit-btn {
    width: 100%;
    padding: clamp(1rem, 3vw, 1.2rem);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border: none;
    border-radius: clamp(8px, 2vw, 12px);
    color: white;
    font-size: clamp(1rem, 2.5vw, 1.1rem);
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;
    box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
    min-height: 48px; /* Touch-friendly minimum */
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 0.5rem;
}

.submit-btn::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
    transition: left 0.5s ease;
}

.submit-btn:hover::before {
    left: 100%;
}

.submit-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
}

.contact-info {
    animation: slideInRight 0.8s ease-out;
}

.info-card {
    background: white;
    border-radius: clamp(16px, 3vw, 24px);
    padding: clamp(1.5rem, 4vw, 2rem);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
    margin-bottom: clamp(1.5rem, 3vw, 2rem);
    transition: all 0.3s ease;
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.info-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
}

.info-header {
    display: flex;
    align-items: center;
    gap: clamp(0.8rem, 2vw, 1rem);
    margin-bottom: clamp(0.8rem, 2vw, 1rem);
    flex-wrap: wrap;
}

@media (max-width: 480px) {
    .info-header {
        flex-direction: column;
        text-align: center;
        gap: 0.8rem;
    }
}

.info-icon {
    width: clamp(45px, 8vw, 50px);
    height: clamp(45px, 8vw, 50px);
    background: linear-gradient(135deg, #667eea, #764ba2);
    border-radius: clamp(10px, 2vw, 12px);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: clamp(1.1rem, 2.5vw, 1.3rem);
    flex-shrink: 0;
    min-width: 44px; /* Touch-friendly minimum */
    min-height: 44px;
}

.info-title {
    font-size: clamp(1.1rem, 2.5vw, 1.2rem);
    font-weight: 600;
    color: #1e293b;
    line-height: 1.3;
}

.info-text {
    color: #64748b;
    line-height: 1.6;
    font-size: clamp(0.9rem, 2vw, 1rem);
}

.loading-overlay {
    display: none;
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.5);
    z-index: 1000;
    justify-content: center;
    align-items: center;
}

.loading-content {
    background: white;
    padding: 2rem;
    border-radius: 16px;
    text-align: center;
    box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
}

.spinner {
    width: 40px;
    height: 40px;
    border: 4px solid #e2e8f0;
    border-top: 4px solid #667eea;
    border-radius: 50%;
    animation: spin 1s linear infinite;
    margin: 0 auto 1rem;
}

@keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
}

@keyframes fadeInUp {
    from {
        opacity: 0;
        transform: translateY(30px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes slideInLeft {
    from {
        opacity: 0;
        transform: translateX(-50px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes slideInRight {
    from {
        opacity: 0;
        transform: translateX(50px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

/* Enhanced Mobile Responsiveness */
@media (max-width: 768px) {
    .container {
        grid-template-columns: 1fr;
        gap: 2rem;
        padding: 0 1rem 2rem;
    }
    
    .contact-form, .info-card {
        padding: 1.5rem;
    }
    
    .contact-hero {
        padding: 3rem 1rem 2rem;
    }
    
    .form-header {
        margin-bottom: 1.5rem;
    }
    
    .hero-content {
        padding: 0 1rem;
    }
}

@media (max-width: 480px) {
    body {
        padding-top: 1rem;
    }
    
    .contact-hero {
        padding: 2.5rem 0.5rem 1.5rem;
        margin-bottom: 1.5rem;
    }
    
    .container {
        padding: 0 0.5rem 1.5rem;
        gap: 1.5rem;
    }
    
    .contact-form, .info-card {
        padding: 1.2rem;
        border-radius: 16px;
    }
    
    .form-input, .form-textarea {
        padding-left: 2.2rem;
        font-size: 16px; /* Prevents zoom on iOS */
    }
    
    .input-icon {
        left: 0.7rem;
        font-size: 1rem;
    }
    
    .submit-btn {
        padding: 1rem;
        font-size: 1rem;
        min-height: 50px;
    }
    
    .info-card:last-child {
        margin-bottom: 0;
    }
}

@media (max-width: 320px) {
    .hero-title {
        font-size: 1.8rem;
    }
    
    .hero-subtitle {
        font-size: 0.95rem;
    }
    
    .contact-form, .info-card {
        padding: 1rem;
    }
    
    .form-input, .form-textarea {
        padding: 0.8rem 0.8rem 0.8rem 2rem;
    }
}

/* Touch and Hover Interactions */
@media (hover: none) {
    .info-card:hover {
        transform: none;
    }
    
    .submit-btn:hover {
        transform: none;
    }
    
    .info-card:active {
        transform: scale(0.98);
        transition: transform 0.1s ease;
    }
    
    .submit-btn:active {
        transform: scale(0.98);
        transition: transform 0.1s ease;
    }
}

/* Improved Focus States for Accessibility */
.form-input:focus, .form-textarea:focus {
    outline: 2px solid #667eea;
    outline-offset: 2px;
}

.submit-btn:focus {
    outline: 2px solid #667eea;
    outline-offset: 2px;
}

/* Loading States */
.submit-btn:disabled {
    opacity: 0.7;
    cursor: not-allowed;
    transform: none !important;
}

.loading-content {
    padding: clamp(1.5rem, 4vw, 2rem);
    border-radius: clamp(12px, 2vw, 16px);
    max-width: 300px;
    margin: 0 1rem;
}

.loading-content p {
    font-size: clamp(0.9rem, 2vw, 1rem);
    margin: 0;
    color: #64748b;
}
</style>
</head>
<body>
    <!-- Hero Section -->
    <section class="contact-hero">
        <div class="hero-content">
            <h1 class="hero-title">Get in Touch</h1>
            <p class="hero-subtitle">We're here to help you plan your perfect journey. Reach out to our travel experts anytime.</p>
        </div>
    </section>

    <!-- Main Content -->
    <div class="container">
        <!-- Contact Form -->
        <div class="contact-form">
            <div class="form-header">
                <h2 class="form-title">Send us a Message</h2>
                <p class="form-subtitle">Tell us about your travel dreams and we'll make them reality</p>
            </div>
            
            <form id="contactForm" action="submit_contact_form.jsp" method="post">
                <div class="form-group">
                    <label for="name" class="form-label">Full Name</label>
                    <div class="input-wrapper">
                        <input type="text" id="name" name="name" class="form-input" placeholder="Enter your full name" required>
                        <i class="fas fa-user input-icon"></i>
                    </div>
                </div>

                <div class="form-group">
                    <label for="email" class="form-label">Email Address</label>
                    <div class="input-wrapper">
                        <input type="email" id="email" name="email" class="form-input" placeholder="your@email.com" required>
                        <i class="fas fa-envelope input-icon"></i>
                    </div>
                </div>

                <div class="form-group">
                    <label for="message" class="form-label">Your Message</label>
                    <div class="input-wrapper">
                        <textarea id="message" name="message" class="form-textarea" placeholder="Tell us about your travel plans, questions, or how we can help you..." required></textarea>
                        <i class="fas fa-comment-dots input-icon"></i>
                    </div>
                </div>

                <button type="submit" class="submit-btn" id="submitBtn">
                    <i class="fas fa-paper-plane"></i>
                    <span>Send Message</span>
                </button>
            </form>
        </div>

        <!-- Contact Information -->
        <div class="contact-info">
            <div class="info-card">
                <div class="info-header">
                    <div class="info-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <h3 class="info-title">Visit Our Office</h3>
                </div>
                <p class="info-text">
                    Travel Dreams Boulevard<br>
                    Adventure District, Explorer City<br>
                    PIN: 123456
                </p>
            </div>

            <div class="info-card">
                <div class="info-header">
                    <div class="info-icon">
                        <i class="fas fa-phone"></i>
                    </div>
                    <h3 class="info-title">Call Us</h3>
                </div>
                <p class="info-text">
                    Phone: +1 (555) 123-4567<br>
                    Toll Free: 1-800-TRAVEL<br>
                    Available 24/7 for emergencies
                </p>
            </div>

            <div class="info-card">
                <div class="info-header">
                    <div class="info-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <h3 class="info-title">Email Us</h3>
                </div>
                <p class="info-text">
                    General: info@touristdestination.com<br>
                    Support: support@touristdestination.com<br>
                    Bookings: bookings@touristdestination.com
                </p>
            </div>

            <div class="info-card">
                <div class="info-header">
                    <div class="info-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h3 class="info-title">Business Hours</h3>
                </div>
                <p class="info-text">
                    Monday - Friday: 9:00 AM - 8:00 PM<br>
                    Saturday: 10:00 AM - 6:00 PM<br>
                    Sunday: 12:00 PM - 5:00 PM
                </p>
            </div>
        </div>
    </div>

    <!-- Loading Overlay -->
    <div class="loading-overlay" id="loadingOverlay">
        <div class="loading-content">
            <div class="spinner"></div>
            <p>Sending your message...</p>
        </div>
    </div>

    <script>
        // Form submission with loading animation
        document.getElementById('contactForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const loadingOverlay = document.getElementById('loadingOverlay');
            const submitBtn = document.getElementById('submitBtn');
            
            // Show loading overlay
            loadingOverlay.style.display = 'flex';
            
            // Disable submit button
            submitBtn.disabled = true;
            submitBtn.style.opacity = '0.7';
            
            // Simulate form processing
            setTimeout(() => {
                // Hide loading
                loadingOverlay.style.display = 'none';
                
                // Show success message
                alert('Thank you! Your message has been sent successfully. We\'ll get back to you soon.');
                
                // Reset form
                this.reset();
                
                // Re-enable button
                submitBtn.disabled = false;
                submitBtn.style.opacity = '1';
            }, 2000);
        });

        // Real-time form validation and micro-interactions
        document.querySelectorAll('.form-input, .form-textarea').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
                this.parentElement.style.transition = 'all 0.3s ease';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
                
                // Validation feedback
                if (this.value.trim() !== '') {
                    this.style.borderColor = '#22c55e';
                    this.style.backgroundColor = 'rgba(34, 197, 94, 0.05)';
                } else {
                    this.style.borderColor = '#e2e8f0';
                    this.style.backgroundColor = 'rgba(248, 250, 252, 0.8)';
                }
            });
            
            // Real-time typing feedback
            input.addEventListener('input', function() {
                const icon = this.nextElementSibling;
                if (this.value.length > 0) {
                    icon.style.color = '#667eea';
                    icon.style.transform = 'scale(1.1)';
                } else {
                    icon.style.color = '#64748b';
                    icon.style.transform = 'scale(1)';
                }
            });
        });

        // Email validation
        const emailInput = document.getElementById('email');
        emailInput.addEventListener('input', function() {
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (emailRegex.test(this.value)) {
                this.style.borderColor = '#22c55e';
            } else if (this.value.length > 0) {
                this.style.borderColor = '#f59e0b';
            }
        });

        // Page load animations
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.info-card');
            cards.forEach((card, index) => {
                card.style.opacity = '0';
                card.style.transform = 'translateY(20px)';
                
                setTimeout(() => {
                    card.style.transition = 'all 0.6s ease';
                    card.style.opacity = '1';
                    card.style.transform = 'translateY(0)';
                }, 200 * (index + 1));
            });
        });

        // Hover effects for info cards
        document.querySelectorAll('.info-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                const icon = this.querySelector('.info-icon');
                icon.style.transform = 'scale(1.1) rotate(5deg)';
                icon.style.transition = 'all 0.3s ease';
            });
            
            card.addEventListener('mouseleave', function() {
                const icon = this.querySelector('.info-icon');
                icon.style.transform = 'scale(1) rotate(0deg)';
            });
        });
    </script>
</body>
</html>