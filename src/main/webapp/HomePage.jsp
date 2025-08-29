<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
  <title>Tourist Destination - Discover Amazing Places</title>
  <link rel="stylesheet" href="css/responsive-framework.css">
  <link rel="stylesheet" href="css/premium-style.css">
  <link rel="stylesheet" href="css/animations.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link
    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Inter:wght@400;500;600&display=swap"
    rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
  <style>
    /* Responsive HomePage Styles */
    body {
      background: var(--color-bg-alt);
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

    /* Responsive Hero Section */
    .hero-section {
      min-height: calc(100vh - 80px); /* Adjust for navbar height */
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
      padding: var(--space-xl) var(--space-md);
      background-attachment: fixed;
    }

    .hero-section::before {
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

    .hero-content {
      position: relative;
      z-index: 2;
      max-width: 800px;
      margin: 0 auto;
      animation: fadeInUp 1s ease-out;
    }

    .hero-title {
      font-size: var(--font-size-display);
      font-weight: 800;
      margin-bottom: var(--space-md);
      line-height: 1.1;
      text-shadow: 0 4px 20px rgba(0, 0, 0, 0.3);
    }

    .hero-subtitle {
      font-size: var(--font-size-xl);
      font-weight: 300;
      margin-bottom: var(--space-xl);
      opacity: 0.9;
      line-height: 1.4;
    }

    .hero-cta {
      display: flex;
      gap: var(--space-md);
      justify-content: center;
      flex-wrap: wrap;
      margin-top: var(--space-xl);
    }

    .hero-btn {
      padding: var(--space-md) var(--space-xl);
      font-size: var(--font-size-lg);
      font-weight: 600;
      border-radius: var(--radius-xl);
      text-decoration: none;
      transition: all var(--transition-base);
      min-width: 180px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: var(--space-sm);
    }

    .hero-btn-primary {
      background: rgba(255, 255, 255, 0.2);
      color: white;
      border: 2px solid rgba(255, 255, 255, 0.3);
      backdrop-filter: blur(10px);
    }

    .hero-btn-primary:hover {
      background: rgba(255, 255, 255, 0.3);
      border-color: rgba(255, 255, 255, 0.5);
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    }

    .hero-btn-secondary {
      background: white;
      color: var(--color-primary);
      border: 2px solid white;
    }

    .hero-btn-secondary:hover {
      background: transparent;
      color: white;
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
    }

    /* Features Section */
    .features-section {
      padding: var(--space-xxl) 0;
      background: var(--color-bg);
    }

    .features-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: var(--space-xl);
      margin-top: var(--space-xl);
    }

    .feature-card {
      background: var(--color-bg);
      padding: var(--space-xl);
      border-radius: var(--radius-2xl);
      box-shadow: var(--shadow-lg);
      text-align: center;
      transition: all var(--transition-base);
      border: 1px solid var(--color-border-light);
    }

    .feature-card:hover {
      transform: translateY(-8px);
      box-shadow: var(--shadow-2xl);
    }

    .feature-icon {
      width: 80px;
      height: 80px;
      margin: 0 auto var(--space-lg);
      background: linear-gradient(135deg, var(--color-primary), var(--color-secondary));
      border-radius: var(--radius-full);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 2rem;
      color: white;
    }

    .feature-title {
      font-size: var(--font-size-xl);
      font-weight: 600;
      margin-bottom: var(--space-md);
      color: var(--color-text);
    }

    .feature-description {
      color: var(--color-text-light);
      line-height: 1.6;
    }

    /* Destinations Preview Section */
    .destinations-preview {
      padding: var(--space-xxl) 0;
      background: var(--color-bg-alt);
    }

    .destinations-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: var(--space-xl);
      margin-top: var(--space-xl);
    }

    .destination-card {
      background: var(--color-bg);
      border-radius: var(--radius-2xl);
      overflow: hidden;
      box-shadow: var(--shadow-lg);
      transition: all var(--transition-base);
    }

    .destination-image {
      width: 100%;
      height: 200px;
      object-fit: cover;
      transition: transform var(--transition-base);
    }

    .destination-card:hover .destination-image {
      transform: scale(1.05);
    }

    .destination-content {
      padding: var(--space-lg);
    }

    .destination-title {
      font-size: var(--font-size-lg);
      font-weight: 700;
      margin-bottom: var(--space-sm);
      color: var(--color-text);
    }

    .destination-location {
      display: flex;
      align-items: center;
      gap: var(--space-xs);
      color: var(--color-text-light);
      margin-bottom: var(--space-md);
      font-size: var(--font-size-sm);
    }

    .destination-description {
      color: var(--color-text-light);
      font-size: var(--font-size-sm);
      line-height: 1.5;
      margin-bottom: var(--space-md);
    }

    .destination-rating {
      display: flex;
      align-items: center;
      gap: var(--space-xs);
      margin-bottom: var(--space-md);
    }

    .rating-stars {
      color: #fbbf24;
    }

    .rating-value {
      font-weight: 600;
      color: var(--color-text);
    }

    .destination-price {
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .price-value {
      font-size: var(--font-size-lg);
      font-weight: 700;
      color: var(--color-primary);
    }

    .view-details-btn {
      padding: var(--space-sm) var(--space-md);
      background: var(--color-primary);
      color: white;
      border: none;
      border-radius: var(--radius-lg);
      font-weight: 600;
      cursor: pointer;
      transition: all var(--transition-base);
    }

    .view-details-btn:hover {
      background: var(--color-primary-dark);
      transform: translateY(-2px);
    }

    /* Call to Action Section */
    .cta-section {
      padding: var(--space-xxl) var(--space-md);
      background: linear-gradient(135deg, var(--color-primary), var(--color-secondary));
      color: white;
      text-align: center;
      margin: var(--space-xxl) 0;
    }

    .cta-content {
      max-width: 800px;
      margin: 0 auto;
    }

    .cta-title {
      font-size: var(--font-size-xxl);
      font-weight: 800;
      margin-bottom: var(--space-md);
    }

    .cta-subtitle {
      font-size: var(--font-size-lg);
      font-weight: 300;
      margin-bottom: var(--space-xl);
      opacity: 0.9;
    }

    .cta-buttons {
      display: flex;
      gap: var(--space-md);
      justify-content: center;
      flex-wrap: wrap;
    }

    .cta-btn {
      padding: var(--space-md) var(--space-xl);
      border-radius: var(--radius-xl);
      font-weight: 600;
      text-decoration: none;
      transition: all var(--transition-base);
      display: inline-flex;
      align-items: center;
      gap: var(--space-sm);
    }

    .cta-btn-primary {
      background: white;
      color: var(--color-primary);
    }

    .cta-btn-primary:hover {
      background: rgba(255, 255, 255, 0.9);
      transform: translateY(-3px);
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    }

    .cta-btn-secondary {
      background: transparent;
      color: white;
      border: 2px solid white;
    }

    .cta-btn-secondary:hover {
      background: rgba(255, 255, 255, 0.1);
      transform: translateY(-3px);
    }

    /* Footer */
    .home-footer {
      background: var(--color-bg);
      padding: var(--space-xl) var(--space-md);
      text-align: center;
      border-top: 1px solid var(--color-border);
    }

    .footer-content {
      max-width: 1200px;
      margin: 0 auto;
    }

    .footer-logo {
      font-size: var(--font-size-xl);
      font-weight: 700;
      margin-bottom: var(--space-md);
      background: linear-gradient(135deg, var(--color-primary), var(--color-secondary));
      -webkit-background-clip: text;
      background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .footer-links {
      display: flex;
      justify-content: center;
      gap: var(--space-lg);
      margin-bottom: var(--space-md);
      flex-wrap: wrap;
    }

    .footer-link {
      color: var(--color-text-light);
      text-decoration: none;
      transition: color var(--transition-base);
    }

    .footer-link:hover {
      color: var(--color-primary);
    }

    .footer-copyright {
      color: var(--color-text-light);
      font-size: var(--font-size-sm);
    }

    /* Responsive Adjustments */
    @media (max-width: 768px) {
      .hero-section {
        min-height: calc(100vh - 70px); /* Adjust for mobile navbar height */
      }
      
      .hero-title {
        font-size: var(--font-size-xxl);
      }

      .hero-subtitle {
        font-size: var(--font-size-md);
      }

      .features-grid,
      .destinations-grid {
        grid-template-columns: 1fr;
      }

      .cta-title {
        font-size: var(--font-size-xl);
      }

      .cta-subtitle {
        font-size: var(--font-size-md);
      }

      .hero-btn,
      .cta-btn {
        padding: var(--space-sm) var(--space-lg);
        font-size: var(--font-size-sm);
        min-width: 140px;
      }
    }

    @media (max-width: 480px) {
      .hero-section {
        min-height: calc(100vh - 65px); /* Adjust for small mobile navbar height */
      }
      
      .hero-content {
        padding: 0 var(--space-sm);
      }

      .hero-title {
        font-size: var(--font-size-xl);
      }

      .hero-subtitle {
        font-size: var(--font-size-sm);
      }

      .hero-cta {
        flex-direction: column;
        gap: var(--space-sm);
      }

      .cta-buttons {
        flex-direction: column;
        gap: var(--space-sm);
      }

      .footer-links {
        flex-direction: column;
        gap: var(--space-sm);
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
    <section class="hero-section">
      <div class="hero-content">
        <h1 class="hero-title">Discover Amazing Destinations</h1>
        <p class="hero-subtitle">Explore the world with our premium travel experiences and create unforgettable memories</p>
        <div class="hero-cta">
          <a href="DestinationDetails.jsp" class="hero-btn hero-btn-primary">
            <i class="fas fa-search"></i>
            Explore Destinations
          </a>
          <a href="Booking.jsp" class="hero-btn hero-btn-secondary">
            <i class="fas fa-calendar-check"></i>
            Book Now
          </a>
        </div>
      </div>
    </section>

    <!-- Features Section -->
    <section class="features-section">
      <div class="container">
        <h2 class="section-title" style="text-align: center; font-size: var(--font-size-xxl); margin-bottom: var(--space-xl);">
          Why Choose Us
        </h2>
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
        </div>
      </div>
    </section>

    <!-- Destinations Preview Section -->
    <section class="destinations-preview">
      <div class="container">
        <h2 class="section-title" style="text-align: center; font-size: var(--font-size-xxl); margin-bottom: var(--space-xl);">
          Popular Destinations
        </h2>
        <div class="destinations-grid">
          <div class="destination-card">
            <img src="Assets/paris1.jpg" alt="Paris" class="destination-image">
            <div class="destination-content">
              <h3 class="destination-title">Paris, France</h3>
              <div class="destination-location">
                <i class="fas fa-map-marker-alt"></i>
                <span>Europe</span>
              </div>
              <p class="destination-description">The City of Light awaits with its iconic landmarks, world-class cuisine, and romantic atmosphere.</p>
              <div class="destination-rating">
                <div class="rating-stars">
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star-half-alt"></i>
                </div>
                <span class="rating-value">4.7</span>
              </div>
              <div class="destination-price">
                <span class="price-value">$1,299</span>
                <button class="view-details-btn">View Details</button>
              </div>
            </div>
          </div>
          <div class="destination-card">
            <img src="Assets/Rome.jpg" alt="Bali" class="destination-image">
            <div class="destination-content">
              <h3 class="destination-title">Bali, Indonesia</h3>
              <div class="destination-location">
                <i class="fas fa-map-marker-alt"></i>
                <span>Asia</span>
              </div>
              <p class="destination-description">Tropical paradise with stunning beaches, vibrant culture, and luxurious resorts.</p>
              <div class="destination-rating">
                <div class="rating-stars">
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="far fa-star"></i>
                </div>
                <span class="rating-value">4.5</span>
              </div>
              <div class="destination-price">
                <span class="price-value">$899</span>
                <button class="view-details-btn">View Details</button>
              </div>
            </div>
          </div>
          <div class="destination-card">
            <img src="Assets/newyork1.jpg" alt="New York" class="destination-image">
            <div class="destination-content">
              <h3 class="destination-title">New York, USA</h3>
              <div class="destination-location">
                <i class="fas fa-map-marker-alt"></i>
                <span>North America</span>
              </div>
              <p class="destination-description">The city that never sleeps offers iconic landmarks, Broadway shows, and diverse cuisine.</p>
              <div class="destination-rating">
                <div class="rating-stars">
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                  <i class="fas fa-star"></i>
                </div>
                <span class="rating-value">4.8</span>
              </div>
              <div class="destination-price">
                <span class="price-value">$1,599</span>
                <button class="view-details-btn">View Details</button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Call to Action Section -->
    <section class="cta-section">
      <div class="cta-content">
        <h2 class="cta-title">Ready for Your Next Adventure?</h2>
        <p class="cta-subtitle">Join thousands of satisfied travelers who have discovered the world with us</p>
        <div class="cta-buttons">
          <a href="CA.jsp" class="cta-btn cta-btn-primary">
            <i class="fas fa-user-plus"></i>
            Create Account
          </a>
          <a href="Contact.jsp" class="cta-btn cta-btn-secondary">
            <i class="fas fa-envelope"></i>
            Contact Us
          </a>
        </div>
      </div>
    </section>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
  </div>

  <script>
    // Add any additional JavaScript if needed
  </script>
</body>
</html>