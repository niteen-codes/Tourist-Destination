<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
<title>Contact Us - TouristDestination</title>
<link rel="stylesheet" href="css/responsive-framework.css">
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
    font-size: clamp(0.9rem, 2vw, 1rem);
    margin: 0;
    padding: 0;
}

/* Ensure proper spacing for fixed navbar */
.content-wrapper {
    padding-top: 80px; /* Default navbar height */
}

@media (max-width: 768px) {
    .content-wrapper {
        padding-top: 70px; /* Mobile navbar height */
    }
}

@media (max-width: 480px) {
    .content-wrapper {
        padding-top: 65px; /* Small mobile navbar height */
    }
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
    min-height: 44px; /* Touch-friendly minimum */
}

.submit-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 12px 30px rgba(102, 126, 234, 0.4);
}

.submit-btn:active {
    transform: translateY(0);
}

.submit-btn.loading {
    pointer-events: none;
}

.submit-btn.loading::after {
    content: '';
    position: absolute;
    width: 16px;
    height: 16px;
    top: 50%;
    left: 50%;
    margin-left: -8px;
    margin-top: -8px;
    border: 2px solid transparent;
    border-top-color: white;
    border-radius: 50%;
    animation: spin 1s linear infinite;
}

.contact-info {
    background: white;
    border-radius: clamp(16px, 3vw, 24px);
    padding: clamp(2rem, 5vw, 3rem);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
    animation: slideInRight 0.8s ease-out;
    border: 1px solid rgba(255, 255, 255, 0.2);
}

.info-header {
    text-align: center;
    margin-bottom: 2rem;
}

.info-title {
    font-size: clamp(1.4rem, 3vw, 1.75rem);
    font-weight: 600;
    color: #1e293b;
    margin-bottom: clamp(0.4rem, 1vw, 0.5rem);
    line-height: 1.2;
}

.info-subtitle {
    color: #64748b;
    font-size: clamp(0.85rem, 2vw, 0.95rem);
    line-height: 1.4;
}

.info-item {
    display: flex;
    align-items: flex-start;
    gap: 1rem;
    margin-bottom: 1.5rem;
    padding: 1rem;
    border-radius: 12px;
    transition: all 0.3s ease;
    background: rgba(102, 126, 234, 0.05);
    border: 1px solid rgba(102, 126, 234, 0.1);
}

.info-item:hover {
    background: rgba(102, 126, 234, 0.1);
    transform: translateY(-2px);
}

.info-icon {
    width: 50px;
    height: 50px;
    background: linear-gradient(135deg, #667eea, #764ba2);
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 1.25rem;
    flex-shrink: 0;
    margin-top: 0.25rem;
}

.info-content h3 {
    font-size: 1.1rem;
    font-weight: 600;
    color: #1e293b;
    margin-bottom: 0.25rem;
}

.info-content p {
    color: #64748b;
    line-height: 1.5;
    margin: 0;
}

.info-content a {
    color: #667eea;
    text-decoration: none;
    font-weight: 500;
    transition: all 0.3s ease;
}

.info-content a:hover {
    color: #5a6fd8;
    text-decoration: underline;
}

.social-links {
    display: flex;
    gap: 1rem;
    margin-top: 2rem;
    justify-content: center;
}

.social-link {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: rgba(102, 126, 234, 0.1);
    display: flex;
    align-items: center;
    justify-content: center;
    color: #667eea;
    font-size: 1.1rem;
    transition: all 0.3s ease;
    text-decoration: none;
}

.social-link:hover {
    background: #667eea;
    color: white;
    transform: translateY(-3px);
}

.map-container {
    height: 250px;
    border-radius: 12px;
    overflow: hidden;
    margin-top: 2rem;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
}

.map-container iframe {
    width: 100%;
    height: 100%;
    border: none;
}

/* Animations */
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
        transform: translateX(-30px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes slideInRight {
    from {
        opacity: 0;
        transform: translateX(30px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

/* Responsive Adjustments */
@media (max-width: 768px) {
    .contact-hero {
        padding: 4rem 1rem 2rem;
    }
    
    .hero-title {
        font-size: clamp(1.75rem, 5vw, 3rem);
    }
    
    .container {
        padding: 0 1rem 2rem;
        gap: 2rem;
    }
    
    .contact-form, .contact-info {
        padding: 1.5rem;
        border-radius: 16px;
    }
    
    .social-links {
        flex-wrap: wrap;
    }
}

@media (max-width: 480px) {
    .contact-hero {
        padding: 3rem 1rem 1.5rem;
    }
    
    .hero-title {
        font-size: clamp(1.5rem, 4vw, 2.5rem);
    }
    
    .container {
        padding: 0 0.5rem 1.5rem;
    }
    
    .form-input, .form-textarea {
        padding: 0.8rem 0.8rem 0.8rem 2.5rem;
    }
    
    .input-icon {
        left: 0.8rem;
        top: 0.8rem;
    }
}
</style>
</head>
<body>
    <!-- Include Navigation -->
    <jsp:include page="Navigation.jsp" />
    
    <!-- Content Wrapper to ensure proper spacing -->
    <div class="content-wrapper">
        <!-- Hero Section -->
        <section class="contact-hero">
            <div class="hero-content">
                <h1 class="hero-title">Get In Touch</h1>
                <p class="hero-subtitle">Have questions or need assistance? Our team is here to help you plan your perfect journey.</p>
            </div>
        </section>

        <!-- Contact Container -->
        <div class="container">
            <!-- Contact Form -->
            <div class="contact-form">
                <div class="form-header">
                    <h2 class="form-title">Send Us a Message</h2>
                    <p class="form-subtitle">Fill out the form below and we'll get back to you as soon as possible.</p>
                </div>
                
                <form id="contactForm">
                    <div class="form-group">
                        <label class="form-label" for="name">Full Name</label>
                        <div class="input-wrapper">
                            <i class="fas fa-user input-icon"></i>
                            <input type="text" id="name" name="name" class="form-input" placeholder="Enter your full name" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="email">Email Address</label>
                        <div class="input-wrapper">
                            <i class="fas fa-envelope input-icon"></i>
                            <input type="email" id="email" name="email" class="form-input" placeholder="Enter your email address" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="subject">Subject</label>
                        <div class="input-wrapper">
                            <i class="fas fa-tag input-icon"></i>
                            <input type="text" id="subject" name="subject" class="form-input" placeholder="Enter subject" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="message">Message</label>
                        <div class="input-wrapper">
                            <i class="fas fa-comment input-icon"></i>
                            <textarea id="message" name="message" class="form-textarea" placeholder="Enter your message" required></textarea>
                        </div>
                    </div>
                    
                    <button type="submit" class="submit-btn">
                        <i class="fas fa-paper-plane"></i>
                        Send Message
                    </button>
                </form>
            </div>
            
            <!-- Contact Information -->
            <div class="contact-info">
                <div class="info-header">
                    <h2 class="info-title">Contact Information</h2>
                    <p class="info-subtitle">Reach out to us through any of these channels</p>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <div class="info-content">
                        <h3>Our Location</h3>
                        <p>123 Travel Street, Adventure City, AC 12345</p>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-phone-alt"></i>
                    </div>
                    <div class="info-content">
                        <h3>Phone Number</h3>
                        <p><a href="tel:+11234567890">+1 (123) 456-7890</a></p>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <div class="info-content">
                        <h3>Email Address</h3>
                        <p><a href="mailto:info@touristdestination.com">info@touristdestination.com</a></p>
                    </div>
                </div>
                
                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="info-content">
                        <h3>Working Hours</h3>
                        <p>Monday - Friday: 9:00 AM - 6:00 PM<br>
                        Saturday: 10:00 AM - 4:00 PM<br>
                        Sunday: Closed</p>
                    </div>
                </div>
                
                <div class="social-links">
                    <a href="#" class="social-link" title="Facebook">
                        <i class="fab fa-facebook-f"></i>
                    </a>
                    <a href="#" class="social-link" title="Twitter">
                        <i class="fab fa-twitter"></i>
                    </a>
                    <a href="#" class="social-link" title="Instagram">
                        <i class="fab fa-instagram"></i>
                    </a>
                    <a href="#" class="social-link" title="LinkedIn">
                        <i class="fab fa-linkedin-in"></i>
                    </a>
                </div>
                
                <div class="map-container">
                    <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3024.1234567890123!2d-74.0059413!3d40.7127753!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2zNDDCsDQyJzQ2LjAiTiA3NMKwMDAnMjEuNCJX!5e0!3m2!1sen!2sus!4v1234567890123!5m2!1sen!2sus" allowfullscreen="" loading="lazy"></iframe>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const contactForm = document.getElementById('contactForm');
            
            contactForm.addEventListener('submit', function(e) {
                e.preventDefault();
                
                const submitBtn = contactForm.querySelector('.submit-btn');
                const originalText = submitBtn.innerHTML;
                
                // Show loading state
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Sending...';
                submitBtn.classList.add('loading');
                submitBtn.disabled = true;
                
                // Get form data
                const formData = new FormData(contactForm);
                const data = {};
                formData.forEach((value, key) => {
                    data[key] = value;
                });
                
                // Simulate form submission
                setTimeout(() => {
                    submitBtn.innerHTML = '<i class="fas fa-check"></i> Message Sent!';
                    submitBtn.classList.remove('loading');
                    
                    // Reset form after success
                    setTimeout(() => {
                        contactForm.reset();
                        submitBtn.innerHTML = originalText;
                        submitBtn.disabled = false;
                        alert('Thank you for your message! We will get back to you soon.');
                    }, 2000);
                }, 2000);
            });
            
            // Add hover effects to info items
            const infoItems = document.querySelectorAll('.info-item');
            infoItems.forEach(item => {
                item.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-2px)';
                });
                
                item.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            });
        });
    </script>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
</body>
</html>