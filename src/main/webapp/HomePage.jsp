<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<jsp:include page="Navigation.jsp"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tourist Destination - Discover Amazing Places</title>
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Responsive HomePage Styles */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Poppins', sans-serif;
  overflow-x: hidden;
  background: #f8fafc;
}

/* Responsive Hero Section */
.hero-section {
  min-height: 100vh;
  background: linear-gradient(135deg, 
    rgba(102, 126, 234, 0.9) 0%, 
    rgba(118, 75, 162, 0.8) 50%,
    rgba(240, 147, 251, 0.7) 100%),
    url('Assets/paris1.jpg') center/cover no-repeat;
  display: flex;
  align-items: center;
  justify-content: center;
  position: relative;
  color: white;
  text-align: center;
  padding: 2rem;
}

/* Mobile-first responsive adjustments */
@media (max-width: 768px) {
  .hero-section {
    min-height: 70vh;
    padding: 1rem;
  }
}

@media (max-width: 480px) {
  .hero-section {
    min-height: 60vh;
    padding: 0.5rem;
  }
}

.hero-section::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: radial-gradient(circle at 30% 70%, 
    rgba(102, 126, 234, 0.3) 0%, 
    transparent 50%),
    radial-gradient(circle at 80% 20%, 
    rgba(240, 147, 251, 0.3) 0%, 
    transparent 50%);
  pointer-events: none;
}

.hero-content {
  max-width: 800px;
  padding: 2rem;
  position: relative;
  z-index: 2;
  animation: fadeInUp 1s ease-out;
  width: 100%;
}

/* Responsive hero content */
@media (max-width: 768px) {
  .hero-content {
    padding: 1rem;
    max-width: 100%;
  }
}

@media (max-width: 480px) {
  .hero-content {
    padding: 0.5rem;
  }
}

.hero-title {
  font-size: clamp(1.8rem, 6vw, 4rem);
  font-weight: 800;
  margin-bottom: 1.5rem;
  background: linear-gradient(135deg, #fff 0%, #e2e8f0 100%);
  -webkit-background-clip: text;
  background-clip: text;
  -webkit-text-fill-color: transparent;
  text-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
  letter-spacing: -1px;
  line-height: 1.1;
}

.hero-subtitle {
  font-size: clamp(0.9rem, 3vw, 1.4rem);
  margin-bottom: 2.5rem;
  color: rgba(255, 255, 255, 0.9);
  font-weight: 300;
  line-height: 1.6;
  animation: fadeInUp 1s ease-out 0.3s both;
  max-width: 600px;
  margin-left: auto;
  margin-right: auto;
}

/* Responsive CTA button */
.hero-cta {
  display: inline-flex;
  align-items: center;
  gap: 0.75rem;
  padding: 1rem 2.5rem;
  background: rgba(255, 255, 255, 0.15);
  border: 2px solid rgba(255, 255, 255, 0.3);
  backdrop-filter: blur(10px);
  color: white;
  text-decoration: none;
  font-size: clamp(0.9rem, 2vw, 1.1rem);
  font-weight: 600;
  border-radius: 50px;
  transition: all 0.4s ease;
  position: relative;
  overflow: hidden;
  animation: fadeInUp 1s ease-out 0.6s both;
  min-height: 44px; /* Touch-friendly */
}

@media (max-width: 768px) {
  .hero-cta {
    padding: 0.8rem 2rem;
    width: auto;
    max-width: 280px;
  }
}

@media (max-width: 480px) {
  .hero-cta {
    padding: 0.7rem 1.5rem;
    font-size: 0.9rem;
    gap: 0.5rem;
    width: 100%;
    max-width: 250px;
    justify-content: center;
  }
}

.hero-cta::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s ease;
}

.hero-cta:hover::before {
  left: 100%;
}

.hero-cta:hover {
  transform: translateY(-3px);
  background: rgba(255, 255, 255, 0.25);
  border-color: rgba(255, 255, 255, 0.5);
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
}

@media (hover: none) {
  .hero-cta:hover {
    transform: none;
  }
  
  .hero-cta:active {
    transform: scale(0.98);
  }
}

/* Floating Elements */
.floating-elements {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  pointer-events: none;
  overflow: hidden;
}

.floating-shape {
  position: absolute;
  opacity: 0.1;
  animation: floatShape 20s ease-in-out infinite;
}

.floating-shape:nth-child(1) {
  top: 20%;
  left: 10%;
  animation-delay: 0s;
}

.floating-shape:nth-child(2) {
  top: 60%;
  right: 10%;
  animation-delay: -7s;
}

.floating-shape:nth-child(3) {
  bottom: 20%;
  left: 20%;
  animation-delay: -14s;
}

@keyframes floatShape {
  0%, 100% { transform: translateY(0) rotate(0deg); }
  33% { transform: translateY(-30px) rotate(120deg); }
  66% { transform: translateY(15px) rotate(240deg); }
}

/* Responsive Features Section */
.features-section {
  padding: clamp(4rem, 8vw, 8rem) 2rem;
  background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
  position: relative;
}

@media (max-width: 768px) {
  .features-section {
    padding: 3rem 1rem;
  }
}

@media (max-width: 480px) {
  .features-section {
    padding: 2rem 0.5rem;
  }
}

.section-header {
  text-align: center;
  max-width: 600px;
  margin: 0 auto 4rem;
  padding: 0 1rem;
}

@media (max-width: 768px) {
  .section-header {
    margin: 0 auto 3rem;
  }
}

@media (max-width: 480px) {
  .section-header {
    margin: 0 auto 2rem;
    padding: 0 0.5rem;
  }
}

.section-title {
  font-size: clamp(1.8rem, 5vw, 3rem);
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 1rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  background-clip: text;
  -webkit-text-fill-color: transparent;
  line-height: 1.2;
}

.section-subtitle {
  font-size: clamp(1rem, 2.5vw, 1.2rem);
  color: #64748b;
  line-height: 1.6;
}

/* Responsive Features Grid */
.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 2rem;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 1rem;
}

@media (max-width: 768px) {
  .features-grid {
    grid-template-columns: 1fr;
    gap: 1.5rem;
    padding: 0 0.5rem;
  }
}

@media (max-width: 480px) {
  .features-grid {
    gap: 1rem;
    padding: 0;
  }
}

.feature-card {
  background: white;
  border-radius: 20px;
  padding: 2.5rem;
  text-align: center;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  transition: all 0.4s ease;
  border: 1px solid rgba(255, 255, 255, 0.2);
  position: relative;
  overflow: hidden;
}

@media (max-width: 768px) {
  .feature-card {
    padding: 2rem;
    border-radius: 16px;
  }
}

@media (max-width: 480px) {
  .feature-card {
    padding: 1.5rem;
    border-radius: 12px;
    margin: 0 0.5rem;
  }
}

.feature-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 25px 50px rgba(102, 126, 234, 0.15);
}

@media (hover: none) {
  .feature-card:hover {
    transform: none;
  }
  
  .feature-card:active {
    transform: scale(0.98);
  }
}

.feature-icon {
  width: 80px;
  height: 80px;
  margin: 0 auto 1.5rem;
  background: linear-gradient(135deg, #667eea, #764ba2);
  border-radius: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 2rem;
  color: white;
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
  animation: float 3s ease-in-out infinite;
}

@media (max-width: 768px) {
  .feature-icon {
    width: 70px;
    height: 70px;
    font-size: 1.8rem;
    border-radius: 16px;
  }
}

@media (max-width: 480px) {
  .feature-icon {
    width: 60px;
    height: 60px;
    font-size: 1.5rem;
    border-radius: 12px;
    margin: 0 auto 1rem;
  }
}

.feature-title {
  font-size: clamp(1.2rem, 3vw, 1.5rem);
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 1rem;
  line-height: 1.3;
}

.feature-description {
  color: #64748b;
  line-height: 1.6;
  font-size: clamp(0.9rem, 2vw, 1rem);
}

.features-grid {
  max-width: 1200px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 2rem;
}

.feature-card {
  background: white;
  border-radius: 20px;
  padding: 2.5rem;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  transition: all 0.4s ease;
  position: relative;
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.2);
}

.feature-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #667eea, #764ba2, #f093fb);
}

.feature-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 25px 50px rgba(102, 126, 234, 0.15);
}

.feature-icon {
  width: 80px;
  height: 80px;
  border-radius: 20px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 1.5rem;
  font-size: 2rem;
  color: white;
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.feature-title {
  font-size: 1.5rem;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 1rem;
}

.feature-description {
  color: #64748b;
  line-height: 1.6;
  margin-bottom: 1.5rem;
}

.feature-link {
  color: #667eea;
  text-decoration: none;
  font-weight: 600;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  transition: all 0.3s ease;
}

.feature-link:hover {
  gap: 1rem;
  color: #764ba2;
}

/* Stats Section */
.stats-section {
  padding: 6rem 2rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  text-align: center;
}

.stats-grid {
  max-width: 1000px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 3rem;
}

.stat-item {
  padding: 1rem;
}

.stat-number {
  font-size: 3rem;
  font-weight: 800;
  display: block;
  margin-bottom: 0.5rem;
  background: rgba(255, 255, 255, 0.9);
  -webkit-background-clip: text;
  background-clip: text;
  -webkit-text-fill-color: transparent;
}

.stat-label {
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.8);
  font-weight: 500;
}

/* Footer */
.premium-footer {
  background: #1e293b;
  color: white;
  text-align: center;
  padding: 3rem 2rem;
}

.footer-content {
  max-width: 1200px;
  margin: 0 auto;
}

.footer-text {
  font-size: 1rem;
  color: rgba(255, 255, 255, 0.8);
  margin-bottom: 1.5rem;
}

.footer-links {
  display: flex;
  justify-content: center;
  gap: 2rem;
  margin-bottom: 2rem;
}

.footer-link {
  color: rgba(255, 255, 255, 0.6);
  text-decoration: none;
  transition: color 0.3s ease;
}

.footer-link:hover {
  color: #667eea;
}

/* Responsive Design */
@media (max-width: 768px) {
  .hero-content {
    padding: 1rem;
  }
  
  .features-section {
    padding: 4rem 1rem;
  }
  
  .features-grid {
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }
  
  .feature-card {
    padding: 2rem;
  }
  
  .stats-section {
    padding: 4rem 1rem;
  }
  
  .stats-grid {
    gap: 2rem;
  }
  
  .footer-links {
    flex-direction: column;
    gap: 1rem;
  }
}

/* Scroll reveal animations */
.reveal {
  opacity: 0;
  transform: translateY(50px);
  transition: all 0.6s ease;
}

.reveal.active {
  opacity: 1;
  transform: translateY(0);
}

</style>
</head>
<body>
    <!-- Hero Section -->
    <section class="hero-section">
        <div class="floating-elements">
            <div class="floating-shape">
                <i class="fas fa-map-marked-alt" style="font-size: 3rem; color: rgba(255,255,255,0.1);"></i>
            </div>
            <div class="floating-shape">
                <i class="fas fa-plane" style="font-size: 2.5rem; color: rgba(255,255,255,0.1);"></i>
            </div>
            <div class="floating-shape">
                <i class="fas fa-compass" style="font-size: 3.5rem; color: rgba(255,255,255,0.1);"></i>
            </div>
        </div>
        
        <div class="hero-content">
            <h1 class="hero-title">Discover Your Next Adventure</h1>
            <p class="hero-subtitle">
                Explore breathtaking destinations, find perfect accommodations, and create memories that last a lifetime. 
                Your dream vacation is just a click away.
            </p>
            
            <% 
            String username = (String) session.getAttribute("username");
            if (username != null) { %>
                <a href="Booking.jsp" class="hero-cta">
                    <i class="fas fa-rocket"></i>
                    Start Your Journey
                </a>
            <% } else { %>
                <a href="Login.jsp" class="hero-cta">
                    <i class="fas fa-sign-in-alt"></i>
                    Get Started
                </a>
            <% } %>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features-section">
        <div class="section-header reveal">
            <h2 class="section-title">Why Choose TouristDestination?</h2>
            <p class="section-subtitle">
                We provide comprehensive travel solutions with cutting-edge technology and personalized service
            </p>
        </div>
        
        <div class="features-grid">
            <div class="feature-card reveal">
                <div class="feature-icon">
                    <i class="fas fa-globe-americas"></i>
                </div>
                <h3 class="feature-title">Global Destinations</h3>
                <p class="feature-description">
                    Discover amazing places around the world with our curated selection of premium destinations, 
                    from exotic beaches to bustling cities.
                </p>
                <a href="DestinationDetails.jsp" class="feature-link">
                    Explore Destinations <i class="fas fa-arrow-right"></i>
                </a>
            </div>
            
            <div class="feature-card reveal">
                <div class="feature-icon">
                    <i class="fas fa-bed"></i>
                </div>
                <h3 class="feature-title">Premium Accommodations</h3>
                <p class="feature-description">
                    Find the perfect place to stay with our wide range of accommodation options, from luxury hotels 
                    to cozy apartments and unique experiences.
                </p>
                <a href="accomodationListing.jsp" class="feature-link">
                    Browse Hotels <i class="fas fa-arrow-right"></i>
                </a>
            </div>
            
            <div class="feature-card reveal">
                <div class="feature-icon">
                    <i class="fas fa-route"></i>
                </div>
                <h3 class="feature-title">Smart Transportation</h3>
                <p class="feature-description">
                    Get to your destination comfortably with our comprehensive transportation options including 
                    flights, trains, and ground transport.
                </p>
                <a href="TransportationOptions.jsp" class="feature-link">
                    View Options <i class="fas fa-arrow-right"></i>
                </a>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats-section">
        <div class="section-header">
            <h2 class="section-title" style="color: white;">Trusted by Travelers Worldwide</h2>
        </div>
        
        <div class="stats-grid">
            <div class="stat-item reveal">
                <span class="stat-number" data-count="50000">0</span>
                <span class="stat-label">Happy Travelers</span>
            </div>
            <div class="stat-item reveal">
                <span class="stat-number" data-count="1200">0</span>
                <span class="stat-label">Destinations</span>
            </div>
            <div class="stat-item reveal">
                <span class="stat-number" data-count="25000">0</span>
                <span class="stat-label">Hotels & Resorts</span>
            </div>
            <div class="stat-item reveal">
                <span class="stat-number" data-count="98">0</span>
                <span class="stat-label">% Satisfaction Rate</span>
            </div>
        </div>
    </section>

    <!-- Premium Footer -->
    <footer class="premium-footer">
        <div class="footer-content">
            <p class="footer-text">
                Experience the world with confidence. Your adventure starts here.
            </p>
            <div class="footer-links">
                <a href="#" class="footer-link">Privacy Policy</a>
                <a href="#" class="footer-link">Terms of Service</a>
                <a href="Contact.jsp" class="footer-link">Contact Us</a>
                <a href="#" class="footer-link">Help Center</a>
            </div>
            <p>&copy; 2024 TouristDestination. All rights reserved. Made with &#10084;&#65039; for travelers.</p>
        </div>
    </footer>

    <script>
    // Scroll reveal animation
    function reveal() {
        const reveals = document.querySelectorAll('.reveal');
        
        reveals.forEach(element => {
            const elementTop = element.getBoundingClientRect().top;
            const elementVisible = 150;
            
            if (elementTop < window.innerHeight - elementVisible) {
                element.classList.add('active');
            }
        });
    }
    
    // Counter animation for stats
    function animateCounters() {
        const counters = document.querySelectorAll('.stat-number');
        
        counters.forEach(counter => {
            const target = parseInt(counter.getAttribute('data-count'));
            const increment = target / 100;
            let current = 0;
            
            const updateCounter = () => {
                if (current < target) {
                    current += increment;
                    counter.textContent = Math.floor(current).toLocaleString();
                    requestAnimationFrame(updateCounter);
                } else {
                    counter.textContent = target.toLocaleString();
                }
            };
            
            // Start animation when element is visible
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        updateCounter();
                        observer.unobserve(entry.target);
                    }
                });
            });
            
            observer.observe(counter);
        });
    }
    
    // Parallax effect for hero section
    function parallaxEffect() {
        const hero = document.querySelector('.hero-section');
        const scrolled = window.pageYOffset;
        
        if (hero) {
            hero.style.transform = `translateY(${scrolled * 0.5}px)`;
        }
    }
    
    // Initialize on page load
    document.addEventListener('DOMContentLoaded', function() {
        // Initial reveal check
        reveal();
        
        // Initialize counter animations
        animateCounters();
        
        // Add scroll event listeners
        window.addEventListener('scroll', () => {
            reveal();
            parallaxEffect();
        });
        
        // Add smooth scrolling to all anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });
    });
    
    // Add loading animation
    window.addEventListener('load', function() {
        document.body.style.opacity = '1';
        document.body.style.transform = 'translateY(0)';
    });
    </script>
    
    <style>
    /* Initial page load animation */
    body {
        opacity: 0;
        transform: translateY(20px);
        transition: all 0.6s ease;
    }
    </style>
</body>
</html>