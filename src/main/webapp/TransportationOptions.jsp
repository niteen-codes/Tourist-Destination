<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<jsp:include page="Navigation.jsp"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Premium Transportation - TouristDestination</title>
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Premium Transportation Options Styles */
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

body {
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(135deg, #f0f4f8 0%, #d6e7f0 100%);
  min-height: 100vh;
  color: #1e293b;
  padding-top: clamp(1rem, 3vw, 2rem);
  font-size: clamp(0.9rem, 2vw, 1rem);
}

/* Hero Section */
.transportation-hero {
  background: linear-gradient(135deg, 
    rgba(79, 172, 254, 0.9) 0%, 
    rgba(0, 242, 254, 0.8) 100%),
    url('Assets/ship1.webp') center/cover no-repeat;
  color: white;
  padding: clamp(4rem, 8vw, 6rem) clamp(1rem, 4vw, 2rem) clamp(3rem, 6vw, 4rem);
  text-align: center;
  position: relative;
  overflow: hidden;
  margin-bottom: clamp(2rem, 6vw, 4rem);
}

.transportation-hero::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: radial-gradient(circle at 30% 70%, 
    rgba(79, 172, 254, 0.3) 0%, 
    transparent 50%),
    radial-gradient(circle at 80% 20%, 
    rgba(0, 242, 254, 0.3) 0%, 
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

.transport-card {
  background: white;
  border-radius: 24px;
  overflow: hidden;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
  transition: all 0.4s ease;
  position: relative;
  cursor: pointer;
  animation: fadeInUp 0.6s ease-out;
  border: 2px solid transparent;
}

.transport-card:nth-child(even) {
  animation-delay: 0.2s;
}

.transport-card:nth-child(3n) {
  animation-delay: 0.4s;
}

.transport-card:hover {
  transform: translateY(-12px) rotateY(5deg);
  box-shadow: 0 25px 50px rgba(79, 172, 254, 0.15);
  border-color: rgba(79, 172, 254, 0.3);
}

.transport-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(135deg, 
    rgba(79, 172, 254, 0.05) 0%, 
    transparent 50%);
  opacity: 0;
  transition: opacity 0.4s ease;
  pointer-events: none;
  z-index: 1;
}

.transport-card:hover::before {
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

.transport-card:hover .card-image img {
  transform: scale(1.1) rotate(2deg);
}

.speed-indicator {
  position: absolute;
  top: 1rem;
  left: 1rem;
  background: rgba(79, 172, 254, 0.95);
  backdrop-filter: blur(10px);
  color: white;
  padding: 0.5rem 1rem;
  border-radius: 20px;
  font-size: 0.875rem;
  font-weight: 600;
  display: flex;
  align-items: center;
  gap: 0.5rem;
  z-index: 2;
}

.eco-badge {
  position: absolute;
  top: 1rem;
  right: 1rem;
  background: rgba(34, 197, 94, 0.95);
  backdrop-filter: blur(10px);
  color: white;
  padding: 0.375rem 0.75rem;
  border-radius: 16px;
  font-size: 0.75rem;
  font-weight: 600;
  z-index: 2;
}

.card-content {
  padding: 2rem;
  position: relative;
  z-index: 2;
}

.transport-title {
  font-size: 1.75rem;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 0.75rem;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.transport-icon {
  width: 45px;
  height: 45px;
  background: linear-gradient(135deg, #4facfe, #00f2fe);
  border-radius: 12px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 1.3rem;
}

.transport-description {
  color: #64748b;
  line-height: 1.6;
  margin-bottom: 1.5rem;
  font-size: 1rem;
}

.transport-specs {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 1rem;
  margin-bottom: 1.5rem;
  padding: 1rem;
  background: #f8fafc;
  border-radius: 12px;
}

.spec-item {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  font-size: 0.875rem;
}

.spec-icon {
  color: #4facfe;
  font-size: 1rem;
}

.spec-value {
  font-weight: 600;
  color: #1e293b;
}

.action-section {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding-top: 1rem;
  border-top: 1px solid #e2e8f0;
}

.price-info {
  display: flex;
  flex-direction: column;
}

.price {
  font-size: 1.5rem;
  font-weight: 700;
  color: #4facfe;
}

.price-unit {
  font-size: 0.875rem;
  color: #64748b;
  font-weight: 400;
}

.select-btn {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
  color: white;
  padding: 0.75rem 1.5rem;
  border: none;
  border-radius: 12px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  font-size: 0.9rem;
  display: flex;
  align-items: center;
  gap: 0.5rem;
}

.select-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
}

.cta-section {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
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
  color: #4facfe;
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

/* Special Transport Cards */
.transport-card.luxury {
  background: linear-gradient(135deg, #fff7ed 0%, #ffedd5 100%);
  border: 2px solid #fed7aa;
}

.transport-card.luxury .transport-icon {
  background: linear-gradient(135deg, #f59e0b, #d97706);
}

.transport-card.luxury .select-btn {
  background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
}

.transport-card.eco {
  background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
  border: 2px solid #bbf7d0;
}

.transport-card.eco .transport-icon {
  background: linear-gradient(135deg, #22c55e, #16a34a);
}

.transport-card.eco .select-btn {
  background: linear-gradient(135deg, #22c55e 0%, #16a34a 100%);
}

/* Responsive Design */
@media (max-width: 768px) {
  .container {
    grid-template-columns: 1fr;
    padding: 0 1rem 2rem;
    gap: 2rem;
  }
  
  .transportation-hero {
    padding: 4rem 1rem 3rem;
  }
  
  .hero-title {
    font-size: 2rem;
  }
  
  .card-content {
    padding: 1.5rem;
  }
  
  .transport-title {
    font-size: 1.5rem;
  }
  
  .transport-specs {
    grid-template-columns: 1fr;
    gap: 0.75rem;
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
  <section class="transportation-hero">
    <div class="hero-content">
      <h1 class="hero-title">Premium Transportation</h1>
      <p class="hero-subtitle">Choose from our selection of world-class transportation options for your perfect journey</p>
    </div>
  </section>

  <!-- Transportation Options Grid -->
  <div class="container">
    <article class="transport-card eco">
      <div class="card-image">
        <img src="Assets/ship1.webp" alt="Luxury Cruise Ship">
        <div class="speed-indicator">
          <i class="fas fa-tachometer-alt"></i> 25 knots
        </div>
        <div class="eco-badge">
          <i class="fas fa-leaf"></i> Eco-Friendly
        </div>
      </div>
      <div class="card-content">
        <h2 class="transport-title">
          <div class="transport-icon">
            <i class="fas fa-ship"></i>
          </div>
          Luxury Cruise Ship
        </h2>
        <p class="transport-description">
          Travel across oceans and seas on luxurious cruise ships with world-class amenities, entertainment, and breathtaking ocean views.
        </p>
        <div class="transport-specs">
          <div class="spec-item">
            <i class="fas fa-clock spec-icon"></i>
            <span class="spec-value">2-14 days</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-users spec-icon"></i>
            <span class="spec-value">2000+ passengers</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-bed spec-icon"></i>
            <span class="spec-value">Premium cabins</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-utensils spec-icon"></i>
            <span class="spec-value">Multiple restaurants</span>
          </div>
        </div>
        <div class="action-section">
          <div class="price-info">
            <div class="price">$899 <span class="price-unit">/ person</span></div>
          </div>
          <a href="Login.jsp" class="select-btn">
            <i class="fas fa-anchor"></i> Select Ship
          </a>
        </div>
      </div>
    </article>

    <article class="transport-card">
      <div class="card-image">
        <img src="Assets/airbus.jpg" alt="Commercial Airbus">
        <div class="speed-indicator">
          <i class="fas fa-plane"></i> 900 km/h
        </div>
      </div>
      <div class="card-content">
        <h2 class="transport-title">
          <div class="transport-icon">
            <i class="fas fa-plane"></i>
          </div>
          Commercial Airbus
        </h2>
        <p class="transport-description">
          Fly with comfort and convenience on modern commercial Airbus aircraft featuring advanced technology and superior passenger comfort.
        </p>
        <div class="transport-specs">
          <div class="spec-item">
            <i class="fas fa-clock spec-icon"></i>
            <span class="spec-value">2-16 hours</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-users spec-icon"></i>
            <span class="spec-value">150-400 passengers</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-wifi spec-icon"></i>
            <span class="spec-value">In-flight WiFi</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-tv spec-icon"></i>
            <span class="spec-value">Entertainment</span>
          </div>
        </div>
        <div class="action-section">
          <div class="price-info">
            <div class="price">$299 <span class="price-unit">/ person</span></div>
          </div>
          <a href="Login.jsp" class="select-btn">
            <i class="fas fa-plane-departure"></i> Book Flight
          </a>
        </div>
      </div>
    </article>

    <article class="transport-card eco">
      <div class="card-image">
        <img src="Assets/bus.jpg" alt="Luxury Coach Bus">
        <div class="speed-indicator">
          <i class="fas fa-bus"></i> 80 km/h
        </div>
        <div class="eco-badge">
          <i class="fas fa-leaf"></i> Low Emission
        </div>
      </div>
      <div class="card-content">
        <h2 class="transport-title">
          <div class="transport-icon">
            <i class="fas fa-bus"></i>
          </div>
          Luxury Coach Bus
        </h2>
        <p class="transport-description">
          Experience comfortable ground transportation with panoramic views, reclining seats, and onboard amenities for scenic routes.
        </p>
        <div class="transport-specs">
          <div class="spec-item">
            <i class="fas fa-clock spec-icon"></i>
            <span class="spec-value">4-12 hours</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-users spec-icon"></i>
            <span class="spec-value">40-60 passengers</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-couch spec-icon"></i>
            <span class="spec-value">Reclining seats</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-mountain spec-icon"></i>
            <span class="spec-value">Scenic routes</span>
          </div>
        </div>
        <div class="action-section">
          <div class="price-info">
            <div class="price">$89 <span class="price-unit">/ person</span></div>
          </div>
          <a href="Login.jsp" class="select-btn">
            <i class="fas fa-route"></i> Select Route
          </a>
        </div>
      </div>
    </article>

    <article class="transport-card luxury">
      <div class="card-image">
        <img src="Assets/jet.jpg" alt="Private Jet">
        <div class="speed-indicator">
          <i class="fas fa-rocket"></i> 950 km/h
        </div>
      </div>
      <div class="card-content">
        <h2 class="transport-title">
          <div class="transport-icon">
            <i class="fas fa-paper-plane"></i>
          </div>
          Private Jet
        </h2>
        <p class="transport-description">
          Enjoy ultimate luxury and privacy with personalized travel on private jets featuring premium amenities and flexible scheduling.
        </p>
        <div class="transport-specs">
          <div class="spec-item">
            <i class="fas fa-clock spec-icon"></i>
            <span class="spec-value">Flexible timing</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-users spec-icon"></i>
            <span class="spec-value">4-12 passengers</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-crown spec-icon"></i>
            <span class="spec-value">VIP service</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-user-tie spec-icon"></i>
            <span class="spec-value">Personal crew</span>
          </div>
        </div>
        <div class="action-section">
          <div class="price-info">
            <div class="price">$4,999 <span class="price-unit">/ hour</span></div>
          </div>
          <a href="Login.jsp" class="select-btn">
            <i class="fas fa-gem"></i> Charter Now
          </a>
        </div>
      </div>
    </article>

    <article class="transport-card">
      <div class="card-image">
        <img src="Assets/special.jpg" alt="Custom Transportation">
        <div class="speed-indicator">
          <i class="fas fa-magic"></i> Custom
        </div>
      </div>
      <div class="card-content">
        <h2 class="transport-title">
          <div class="transport-icon">
            <i class="fas fa-star-of-life"></i>
          </div>
          Special Transportation
        </h2>
        <p class="transport-description">
          Unique and extraordinary transportation options tailored to your specific needs. Contact us for personalized arrangements.
        </p>
        <div class="transport-specs">
          <div class="spec-item">
            <i class="fas fa-phone spec-icon"></i>
            <span class="spec-value">Personal consultation</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-cog spec-icon"></i>
            <span class="spec-value">Fully customizable</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-headset spec-icon"></i>
            <span class="spec-value">24/7 support</span>
          </div>
          <div class="spec-item">
            <i class="fas fa-globe spec-icon"></i>
            <span class="spec-value">Worldwide</span>
          </div>
        </div>
        <div class="action-section">
          <div class="price-info">
            <div class="price">Contact <span class="price-unit">for quote</span></div>
          </div>
          <a href="Login.jsp" class="select-btn">
            <i class="fas fa-phone"></i> Contact Us
          </a>
        </div>
      </div>
    </article>
  </div>

  <!-- Call to Action Section -->
  <section class="cta-section">
    <div class="cta-content">
      <h2 class="cta-title">Ready to Travel in Style?</h2>
      <p class="cta-description">
        Select your preferred transportation method and begin your extraordinary journey today.
      </p>
      <a href="Login.jsp" class="cta-button">
        <i class="fas fa-compass"></i> Start Your Journey
      </a>
    </div>
  </section>
</body>
</html>