<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
<title>Discover Amazing Destinations - TouristDestination</title>
<link rel="stylesheet" href="css/responsive-framework.css">
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Premium Destination Details Styles */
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

/* Hero Section */
.destinations-hero {
  background: linear-gradient(135deg, 
    rgba(102, 126, 234, 0.9) 0%, 
    rgba(118, 75, 162, 0.8) 100%),
    url('Assets/paris1.jpg') center/cover no-repeat;
  color: white;
  padding: 8rem 2rem 4rem;
  text-align: center;
  position: relative;
  overflow: hidden;
}

.destinations-hero::before {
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
  position: relative;
  z-index: 2;
  max-width: 800px;
  margin: 0 auto;
}

.hero-title {
  font-size: clamp(2.5rem, 5vw, 4rem);
  font-weight: 700;
  margin-bottom: 1.5rem;
  animation: fadeInUp 1s ease-out;
}

.hero-subtitle {
  font-size: clamp(1.1rem, 2vw, 1.4rem);
  opacity: 0.9;
  animation: fadeInUp 1s ease-out 0.3s both;
}

/* Container */
.destinations-container {
  max-width: 1400px;
  margin: 0 auto;
  padding: 4rem 2rem;
}

.section-header {
  text-align: center;
  margin-bottom: 3rem;
}

.section-title {
  font-size: 2.5rem;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 1rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  background-clip: text;
  -webkit-text-fill-color: transparent;
}

.section-subtitle {
  font-size: 1.2rem;
  color: #64748b;
  max-width: 600px;
  margin: 0 auto;
}

/* Destinations Grid */
.destinations-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
  gap: 2.5rem;
  margin-top: 2rem;
}

/* Destination Card */
.destination-card {
  background: white;
  border-radius: 24px;
  overflow: hidden;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
  transition: all 0.4s ease;
  position: relative;
  cursor: pointer;
  animation: fadeInUp 0.6s ease-out;
}

.destination-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 25px 50px rgba(102, 126, 234, 0.15);
}

.destination-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, 
    rgba(102, 126, 234, 0.05) 0%, 
    transparent 50%);
  opacity: 0;
  transition: opacity 0.4s ease;
  pointer-events: none;
  z-index: 1;
}

.destination-card:hover::before {
  opacity: 1;
}

/* Image Gallery */
.image-gallery {
  position: relative;
  height: 300px;
  overflow: hidden;
}

.gallery-main {
  position: relative;
  height: 100%;
}

.gallery-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.6s ease;
  position: absolute;
  top: 0;
  left: 0;
  opacity: 0;
}

.gallery-image.active {
  opacity: 1;
}

.gallery-image:hover {
  transform: scale(1.05);
}

/* Gallery Navigation */
.gallery-nav {
  position: absolute;
  bottom: 1rem;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 0.5rem;
  z-index: 3;
}

.gallery-dot {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.5);
  cursor: pointer;
  transition: all 0.3s ease;
}

.gallery-dot.active {
  background: white;
  transform: scale(1.2);
}

/* Card Content */
.card-content {
  padding: 2rem;
  position: relative;
  z-index: 2;
}

.destination-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 1rem;
  flex-wrap: wrap;
  gap: 1rem;
}

.destination-title {
  font-size: 1.75rem;
  font-weight: 700;
  color: #1e293b;
  margin: 0;
}

.destination-price {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  padding: 0.5rem 1rem;
  border-radius: 20px;
  font-weight: 600;
  font-size: 1.1rem;
  white-space: nowrap;
}

.destination-location {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  color: #64748b;
  margin-bottom: 1rem;
  font-size: 0.95rem;
}

.destination-description {
  color: #64748b;
  line-height: 1.6;
  margin-bottom: 1.5rem;
}

.destination-meta {
  display: flex;
  gap: 1.5rem;
  margin-bottom: 1.5rem;
  flex-wrap: wrap;
}

.meta-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.9rem;
  color: #64748b;
}

.meta-item i {
  color: #667eea;
}

/* Rating */
.destination-rating {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  margin-bottom: 1.5rem;
}

.rating-stars {
  display: flex;
  gap: 0.25rem;
}

.rating-stars i {
  color: #fbbf24;
  font-size: 0.9rem;
}

.rating-value {
  font-weight: 600;
  color: #1e293b;
}

.reviews-count {
  color: #64748b;
  font-size: 0.9rem;
}

/* Action Buttons */
.action-buttons {
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
}

.btn {
  padding: 0.75rem 1.5rem;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 0.5rem;
  text-decoration: none;
  font-family: 'Poppins', sans-serif;
  border: none;
  font-size: 0.95rem;
  min-height: 44px; /* Touch-friendly */
}

.btn-primary {
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.btn-primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 12px 30px rgba(102, 126, 234, 0.4);
}

.btn-secondary {
  background: rgba(102, 126, 234, 0.1);
  color: #667eea;
  border: 1px solid rgba(102, 126, 234, 0.3);
}

.btn-secondary:hover {
  background: rgba(102, 126, 234, 0.2);
  transform: translateY(-2px);
}

/* Features Grid */
.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  margin-top: 3rem;
}

.feature-card {
  background: rgba(102, 126, 234, 0.05);
  border-radius: 16px;
  padding: 1.5rem;
  border: 1px solid rgba(102, 126, 234, 0.1);
  transition: all 0.3s ease;
}

.feature-card:hover {
  background: rgba(102, 126, 234, 0.1);
  transform: translateY(-4px);
}

.feature-icon {
  width: 50px;
  height: 50px;
  background: linear-gradient(135deg, #667eea, #764ba2);
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 1.25rem;
  margin-bottom: 1rem;
}

.feature-title {
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 0.5rem;
  font-size: 1.1rem;
}

.feature-description {
  color: #64748b;
  font-size: 0.9rem;
  line-height: 1.5;
}

/* Responsive Adjustments */
@media (max-width: 1024px) {
  .destinations-grid {
    grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
    gap: 2rem;
  }
  
  .destination-header {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .destination-price {
    align-self: flex-start;
  }
}

@media (max-width: 768px) {
  .destinations-hero {
    padding: 6rem 1rem 3rem;
  }
  
  .hero-title {
    font-size: clamp(2rem, 6vw, 3rem);
  }
  
  .hero-subtitle {
    font-size: clamp(1rem, 3vw, 1.2rem);
  }
  
  .destinations-container {
    padding: 2rem 1rem;
  }
  
  .destinations-grid {
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }
  
  .destination-card {
    border-radius: 20px;
  }
  
  .card-content {
    padding: 1.5rem;
  }
  
  .destination-title {
    font-size: 1.5rem;
  }
  
  .features-grid {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 480px) {
  .destinations-hero {
    padding: 5rem 1rem 2rem;
  }
  
  .hero-title {
    font-size: clamp(1.75rem, 5vw, 2.5rem);
  }
  
  .destinations-container {
    padding: 1.5rem 0.5rem;
  }
  
  .section-title {
    font-size: 2rem;
  }
  
  .action-buttons {
    flex-direction: column;
  }
  
  .btn {
    width: 100%;
    justify-content: center;
  }
  
  .destination-meta {
    flex-direction: column;
    gap: 0.75rem;
  }
}

/* Animations */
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
  <!-- Include Navigation -->
  <jsp:include page="Navigation.jsp" />
  
  <!-- Content Wrapper to ensure proper spacing -->
  <div class="content-wrapper">
    <!-- Hero Section -->
    <section class="destinations-hero">
      <div class="hero-content">
        <h1 class="hero-title">Discover Amazing Destinations</h1>
        <p class="hero-subtitle">Explore our curated collection of breathtaking destinations around the world</p>
      </div>
    </section>

    <!-- Destinations Container -->
    <div class="destinations-container">
      <div class="section-header">
        <h2 class="section-title">Featured Destinations</h2>
        <p class="section-subtitle">Handpicked locations that offer unique experiences and unforgettable memories</p>
      </div>
      
      <div class="destinations-grid">
        <!-- Destination Card 1 -->
        <div class="destination-card">
          <div class="image-gallery">
            <div class="gallery-main">
              <img src="Assets/paris1.jpg" alt="Paris" class="gallery-image active">
              <img src="Assets/paris2.jpg" alt="Paris" class="gallery-image">
              <img src="Assets/paris.webp" alt="Paris" class="gallery-image">
            </div>
            <div class="gallery-nav">
              <div class="gallery-dot active"></div>
              <div class="gallery-dot"></div>
              <div class="gallery-dot"></div>
            </div>
          </div>
          
          <div class="card-content">
            <div class="destination-header">
              <h3 class="destination-title">Paris, France</h3>
              <div class="destination-price">$1,299</div>
            </div>
            
            <div class="destination-location">
              <i class="fas fa-map-marker-alt"></i>
              <span>Europe</span>
            </div>
            
            <p class="destination-description">The City of Light awaits with its iconic landmarks, world-class cuisine, and romantic atmosphere. Experience the magic of Paris with our exclusive packages.</p>
            
            <div class="destination-meta">
              <div class="meta-item">
                <i class="fas fa-calendar"></i>
                <span>5 Days</span>
              </div>
              <div class="meta-item">
                <i class="fas fa-hotel"></i>
                <span>Luxury Stay</span>
              </div>
              <div class="meta-item">
                <i class="fas fa-utensils"></i>
                <span>Included Meals</span>
              </div>
            </div>
            
            <div class="destination-rating">
              <div class="rating-stars">
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star-half-alt"></i>
              </div>
              <span class="rating-value">4.7</span>
              <span class="reviews-count">(248 reviews)</span>
            </div>
            
            <div class="action-buttons">
              <a href="Booking.jsp" class="btn btn-primary">
                <i class="fas fa-calendar-check"></i>
                Book Now
              </a>
              <button class="btn btn-secondary">
                <i class="fas fa-heart"></i>
                Save
              </button>
            </div>
          </div>
        </div>
        
        <!-- Destination Card 2 -->
        <div class="destination-card">
          <div class="image-gallery">
            <div class="gallery-main">
              <img src="Assets/ctp.jpg" alt="Bali" class="gallery-image active">
              <img src="Assets/ctp.jpg" alt="Bali" class="gallery-image">
              <img src="Assets/ctp.jpg" alt="Bali" class="gallery-image">
            </div>
            <div class="gallery-nav">
              <div class="gallery-dot active"></div>
              <div class="gallery-dot"></div>
              <div class="gallery-dot"></div>
            </div>
          </div>
          
          <div class="card-content">
            <div class="destination-header">
              <h3 class="destination-title">Bali, Indonesia</h3>
              <div class="destination-price">$899</div>
            </div>
            
            <div class="destination-location">
              <i class="fas fa-map-marker-alt"></i>
              <span>Asia</span>
            </div>
            
            <p class="destination-description">Tropical paradise with stunning beaches, vibrant culture, and luxurious resorts. Discover the spiritual heart of Indonesia with our curated Bali experience.</p>
            
            <div class="destination-meta">
              <div class="meta-item">
                <i class="fas fa-calendar"></i>
                <span>7 Days</span>
              </div>
              <div class="meta-item">
                <i class="fas fa-hotel"></i>
                <span>Resort Stay</span>
              </div>
              <div class="meta-item">
                <i class="fas fa-utensils"></i>
                <span>Included Meals</span>
              </div>
            </div>
            
            <div class="destination-rating">
              <div class="rating-stars">
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="far fa-star"></i>
              </div>
              <span class="rating-value">4.5</span>
              <span class="reviews-count">(192 reviews)</span>
            </div>
            
            <div class="action-buttons">
              <a href="Booking.jsp" class="btn btn-primary">
                <i class="fas fa-calendar-check"></i>
                Book Now
              </a>
              <button class="btn btn-secondary">
                <i class="fas fa-heart"></i>
                Save
              </button>
            </div>
          </div>
        </div>
        
        <!-- Destination Card 3 -->
        <div class="destination-card">
          <div class="image-gallery">
            <div class="gallery-main">
              <img src="Assets/newyork1.jpg" alt="New York" class="gallery-image active">
              <img src="Assets/Newyork.jpg" alt="New York" class="gallery-image">
              <img src="Assets/Sydney, Australia.jpg" alt="New York" class="gallery-image">
            </div>
            <div class="gallery-nav">
              <div class="gallery-dot active"></div>
              <div class="gallery-dot"></div>
              <div class="gallery-dot"></div>
            </div>
          </div>
          
          <div class="card-content">
            <div class="destination-header">
              <h3 class="destination-title">New York, USA</h3>
              <div class="destination-price">$1,599</div>
            </div>
            
            <div class="destination-location">
              <i class="fas fa-map-marker-alt"></i>
              <span>North America</span>
            </div>
            
            <p class="destination-description">The city that never sleeps offers iconic landmarks, Broadway shows, and diverse cuisine. Experience the energy of New York with our exclusive packages.</p>
            
            <div class="destination-meta">
              <div class="meta-item">
                <i class="fas fa-calendar"></i>
                <span>6 Days</span>
              </div>
              <div class="meta-item">
                <i class="fas fa-hotel"></i>
                <span>City Hotel</span>
              </div>
              <div class="meta-item">
                <i class="fas fa-utensils"></i>
                <span>Included Meals</span>
              </div>
            </div>
            
            <div class="destination-rating">
              <div class="rating-stars">
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
                <i class="fas fa-star"></i>
              </div>
              <span class="rating-value">4.8</span>
              <span class="reviews-count">(315 reviews)</span>
            </div>
            
            <div class="action-buttons">
              <a href="Booking.jsp" class="btn btn-primary">
                <i class="fas fa-calendar-check"></i>
                Book Now
              </a>
              <button class="btn btn-secondary">
                <i class="fas fa-heart"></i>
                Save
              </button>
            </div>
          </div>
        </div>
      </div>
      
      <!-- Features Section -->
      <div class="features-grid">
        <div class="feature-card">
          <div class="feature-icon">
            <i class="fas fa-globe"></i>
          </div>
          <h3 class="feature-title">Worldwide Destinations</h3>
          <p class="feature-description">Access to over 500+ destinations across 50+ countries with detailed information and reviews.</p>
        </div>
        
        <div class="feature-card">
          <div class="feature-icon">
            <i class="fas fa-bed"></i>
          </div>
          <h3 class="feature-title">Premium Accommodations</h3>
          <p class="feature-description">Handpicked hotels, villas, and apartments with exclusive deals and discounts.</p>
        </div>
        
        <div class="feature-card">
          <div class="feature-icon">
            <i class="fas fa-plane"></i>
          </div>
          <h3 class="feature-title">Seamless Travel</h3>
          <p class="feature-description">End-to-end travel planning with transportation, bookings, and 24/7 support.</p>
        </div>
        
        <div class="feature-card">
          <div class="feature-icon">
            <i class="fas fa-shield-alt"></i>
          </div>
          <h3 class="feature-title">Secure Booking</h3>
          <p class="feature-description">Safe and secure payment processing with full refund protection guarantee.</p>
        </div>
      </div>
    </div>
  </div>

  <!-- Include Footer -->
  <jsp:include page="Footer.jsp" />

  <script>
    // Image gallery functionality
    document.addEventListener('DOMContentLoaded', function() {
      const galleries = document.querySelectorAll('.image-gallery');
      
      galleries.forEach(gallery => {
        const images = gallery.querySelectorAll('.gallery-image');
        const dots = gallery.querySelectorAll('.gallery-dot');
        let currentIndex = 0;
        
        function showImage(index) {
          // Hide all images
          images.forEach(img => img.classList.remove('active'));
          dots.forEach(dot => dot.classList.remove('active'));
          
          // Show current image
          images[index].classList.add('active');
          dots[index].classList.add('active');
          
          currentIndex = index;
        }
        
        // Add click events to dots
        dots.forEach((dot, index) => {
          dot.addEventListener('click', () => {
            showImage(index);
          });
        });
        
        // Auto-rotate images every 5 seconds
        setInterval(() => {
          let nextIndex = (currentIndex + 1) % images.length;
          showImage(nextIndex);
        }, 5000);
      });
      
      // Add hover effects to cards
      const cards = document.querySelectorAll('.destination-card');
      cards.forEach(card => {
        card.addEventListener('mouseenter', function() {
          this.style.transform = 'translateY(-8px)';
        });
        
        card.addEventListener('mouseleave', function() {
          this.style.transform = 'translateY(0)';
        });
      });
    });
  </script>
</body>
</html>