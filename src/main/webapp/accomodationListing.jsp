<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<jsp:include page="Navigation.jsp"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Premium Accommodations - TouristDestination</title>
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Premium Accommodation Listing Styles */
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

/* Hero Section */
.accommodation-hero {
  background: linear-gradient(135deg, 
    rgba(102, 126, 234, 0.9) 0%, 
    rgba(118, 75, 162, 0.8) 100%),
    url('Assets/HOTEL.avif') center/cover no-repeat;
  color: white;
  padding: clamp(4rem, 8vw, 6rem) clamp(1rem, 4vw, 2rem) clamp(3rem, 6vw, 4rem);
  text-align: center;
  position: relative;
  overflow: hidden;
  margin-bottom: clamp(2rem, 6vw, 4rem);
}

.accommodation-hero::before {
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
  max-width: 1400px;
  margin: 0 auto;
  padding: 0 clamp(1rem, 4vw, 2rem) clamp(2rem, 6vw, 4rem);
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: clamp(1.5rem, 4vw, 2.5rem);
}

@media (max-width: 768px) {
  .container {
    grid-template-columns: 1fr;
    gap: 1.5rem;
    padding: 0 1rem 2rem;
  }
}

@media (max-width: 480px) {
  .container {
    gap: 1rem;
    padding: 0 0.8rem 1.5rem;
  }
}

.accommodation-card {
  background: white;
  border-radius: 24px;
  overflow: hidden;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
  transition: all 0.4s ease;
  position: relative;
  cursor: pointer;
  animation: fadeInUp 0.6s ease-out;
}

.accommodation-card:nth-child(even) {
  animation-delay: 0.2s;
}

.accommodation-card:nth-child(3n) {
  animation-delay: 0.4s;
}

.accommodation-card:hover {
  transform: translateY(-12px);
  box-shadow: 0 25px 50px rgba(102, 126, 234, 0.15);
}

.accommodation-card::before {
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

.accommodation-card:hover::before {
  opacity: 1;
}

.card-image {
  position: relative;
  height: 280px;
  overflow: hidden;
}

.card-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.6s ease;
}

.accommodation-card:hover .card-image img {
  transform: scale(1.1);
}

.card-badge {
  position: absolute;
  top: 1rem;
  right: 1rem;
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(10px);
  color: #667eea;
  padding: 0.5rem 1rem;
  border-radius: 20px;
  font-size: 0.875rem;
  font-weight: 600;
  z-index: 2;
}

.card-content {
  padding: 2rem;
  position: relative;
  z-index: 2;
}

.accommodation-title {
  font-size: 1.75rem;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 0.75rem;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.accommodation-icon {
  width: 45px;
  height: 45px;
  background: linear-gradient(135deg, #667eea, #764ba2);
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 1.3rem;
}

.accommodation-description {
  color: #64748b;
  line-height: 1.6;
  margin-bottom: 1.5rem;
  font-size: 1rem;
}

.features-list {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
  margin-bottom: 1.5rem;
}

.feature-tag {
  background: rgba(102, 126, 234, 0.1);
  color: #667eea;
  padding: 0.375rem 0.75rem;
  border-radius: 20px;
  font-size: 0.875rem;
  font-weight: 500;
  display: flex;
  align-items: center;
  gap: 0.375rem;
}

.feature-tag i {
  font-size: 0.75rem;
}

.price-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 1rem;
  border-top: 1px solid #e2e8f0;
}

.price {
  font-size: 1.5rem;
  font-weight: 700;
  color: #667eea;
}

.price-unit {
  font-size: 0.875rem;
  color: #64748b;
  font-weight: 400;
}

.book-btn {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 0.75rem 1.5rem;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  font-size: 0.9rem;
}

.book-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
}

.cta-section {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  padding: 4rem 2rem;
  text-align: center;
  color: white;
  position: relative;
  overflow: hidden;
}

.cta-section::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: radial-gradient(circle at 50% 50%, 
    rgba(255, 255, 255, 0.1) 0%, 
    transparent 70%);
  pointer-events: none;
}

.cta-content {
  position: relative;
  z-index: 2;
  max-width: 600px;
  margin: 0 auto;
}

.cta-title {
  font-size: 2.5rem;
  font-weight: 700;
  margin-bottom: 1rem;
}

.cta-description {
  font-size: 1.2rem;
  opacity: 0.9;
  margin-bottom: 2rem;
}

.cta-button {
  background: white;
  color: #667eea;
  padding: 1rem 2rem;
  border: none;
  border-radius: 16px;
  font-size: 1.1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  display: inline-block;
}

.cta-button:hover {
  transform: translateY(-3px);
  box-shadow: 0 15px 35px rgba(255, 255, 255, 0.2);
}

/* Responsive Design */
@media (max-width: 768px) {
  .container {
    grid-template-columns: 1fr;
    padding: 0 1rem 2rem;
    gap: 2rem;
  }
  
  .accommodation-hero {
    padding: 4rem 1rem 3rem;
  }
  
  .hero-title {
    font-size: 2rem;
  }
  
  .card-content {
    padding: 1.5rem;
  }
  
  .accommodation-title {
    font-size: 1.5rem;
  }
}

/* Animation keyframes */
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
</style>
</head>
<body>
  <!-- Hero Section -->
  <section class="accommodation-hero">
    <div class="hero-content">
      <h1 class="hero-title">Premium Accommodations</h1>
      <p class="hero-subtitle">Discover exceptional places to stay that match your travel style and budget</p>
    </div>
  </section>

  <!-- Accommodations Grid -->
  <div class="container">
    <article class="accommodation-card">
      <div class="card-image">
        <img src="Assets/HOTEL.avif" alt="Luxury Hotel">
        <div class="card-badge">
          <i class="fas fa-star"></i> Premium
        </div>
      </div>
      <div class="card-content">
        <h2 class="accommodation-title">
          <div class="accommodation-icon">
            <i class="fas fa-hotel"></i>
          </div>
          Luxury Hotel
        </h2>
        <p class="accommodation-description">
          Stay in luxury hotels with comfortable rooms, top-notch amenities, world-class service, and unforgettable experiences.
        </p>
        <div class="features-list">
          <span class="feature-tag">
            <i class="fas fa-wifi"></i> Free WiFi
          </span>
          <span class="feature-tag">
            <i class="fas fa-swimming-pool"></i> Pool
          </span>
          <span class="feature-tag">
            <i class="fas fa-concierge-bell"></i> Room Service
          </span>
        </div>
        <div class="price-section">
          <div class="price">
            $200 <span class="price-unit">/ night</span>
          </div>
          <a href="Login.jsp" class="book-btn">
            <i class="fas fa-calendar-check"></i> Book Now
          </a>
        </div>
      </div>
    </article>

    <article class="accommodation-card">
      <div class="card-image">
        <img src="Assets/apartment.webp" alt="Modern Apartment">
        <div class="card-badge">
          <i class="fas fa-home"></i> Popular
        </div>
      </div>
      <div class="card-content">
        <h2 class="accommodation-title">
          <div class="accommodation-icon">
            <i class="fas fa-building"></i>
          </div>
          Modern Apartment
        </h2>
        <p class="accommodation-description">
          Experience the convenience of staying in fully-furnished apartments with kitchen facilities and home-like comfort.
        </p>
        <div class="features-list">
          <span class="feature-tag">
            <i class="fas fa-utensils"></i> Kitchen
          </span>
          <span class="feature-tag">
            <i class="fas fa-tv"></i> Smart TV
          </span>
          <span class="feature-tag">
            <i class="fas fa-car"></i> Parking
          </span>
        </div>
        <div class="price-section">
          <div class="price">
            $120 <span class="price-unit">/ night</span>
          </div>
          <a href="Login.jsp" class="book-btn">
            <i class="fas fa-calendar-check"></i> Book Now
          </a>
        </div>
      </div>
    </article>

    <article class="accommodation-card">
      <div class="card-image">
        <img src="Assets/villa.webp" alt="Private Villa">
        <div class="card-badge">
          <i class="fas fa-crown"></i> Exclusive
        </div>
      </div>
      <div class="card-content">
        <h2 class="accommodation-title">
          <div class="accommodation-icon">
            <i class="fas fa-home"></i>
          </div>
          Private Villa
        </h2>
        <p class="accommodation-description">
          Rent a private villa for an exclusive and secluded retreat with breathtaking views and ultimate privacy.
        </p>
        <div class="features-list">
          <span class="feature-tag">
            <i class="fas fa-swimming-pool"></i> Private Pool
          </span>
          <span class="feature-tag">
            <i class="fas fa-leaf"></i> Garden
          </span>
          <span class="feature-tag">
            <i class="fas fa-user-tie"></i> Butler
          </span>
        </div>
        <div class="price-section">
          <div class="price">
            $450 <span class="price-unit">/ night</span>
          </div>
          <a href="Login.jsp" class="book-btn">
            <i class="fas fa-calendar-check"></i> Book Now
          </a>
        </div>
      </div>
    </article>

    <article class="accommodation-card">
      <div class="card-image">
        <img src="Assets/Hostel.jpg" alt="Budget Hostel">
        <div class="card-badge">
          <i class="fas fa-dollar-sign"></i> Budget
        </div>
      </div>
      <div class="card-content">
        <h2 class="accommodation-title">
          <div class="accommodation-icon">
            <i class="fas fa-bed"></i>
          </div>
          Budget Hostel
        </h2>
        <p class="accommodation-description">
          Travel on a budget by staying in comfortable dormitories with shared facilities and meet fellow travelers.
        </p>
        <div class="features-list">
          <span class="feature-tag">
            <i class="fas fa-users"></i> Social
          </span>
          <span class="feature-tag">
            <i class="fas fa-map-marked-alt"></i> Tours
          </span>
          <span class="feature-tag">
            <i class="fas fa-lock"></i> Lockers
          </span>
        </div>
        <div class="price-section">
          <div class="price">
            $25 <span class="price-unit">/ night</span>
          </div>
          <a href="Login.jsp" class="book-btn">
            <i class="fas fa-calendar-check"></i> Book Now
          </a>
        </div>
      </div>
    </article>

    <article class="accommodation-card">
      <div class="card-image">
        <img src="Assets/special.jpg" alt="Special Accommodation">
        <div class="card-badge">
          <i class="fas fa-magic"></i> Custom
        </div>
      </div>
      <div class="card-content">
        <h2 class="accommodation-title">
          <div class="accommodation-icon">
            <i class="fas fa-star-of-life"></i>
          </div>
          Special Accommodation
        </h2>
        <p class="accommodation-description">
          Unique and extraordinary accommodations tailored to your specific needs. Contact us for personalized options.
        </p>
        <div class="features-list">
          <span class="feature-tag">
            <i class="fas fa-phone"></i> Personal Consultation
          </span>
          <span class="feature-tag">
            <i class="fas fa-cog"></i> Customizable
          </span>
          <span class="feature-tag">
            <i class="fas fa-headset"></i> 24/7 Support
          </span>
        </div>
        <div class="price-section">
          <div class="price">
            Contact <span class="price-unit">for pricing</span>
          </div>
          <a href="Login.jsp" class="book-btn">
            <i class="fas fa-phone"></i> Contact Us
          </a>
        </div>
      </div>
    </article>
  </div>

  <!-- Call to Action Section -->
  <section class="cta-section">
    <div class="cta-content">
      <h2 class="cta-title">Ready to Begin Your Journey?</h2>
      <p class="cta-description">
        Choose from our premium accommodations and start planning your perfect getaway today.
      </p>
      <a href="Login.jsp" class="cta-button">
        <i class="fas fa-plane-departure"></i> Start Your Adventure
      </a>
    </div>
  </section>
</body>
</html>
