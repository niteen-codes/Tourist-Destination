<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
  <title>Premium Accommodations - TouristDestination</title>
  <link rel="stylesheet" href="css/responsive-framework.css">
  <link rel="stylesheet" href="css/premium-style.css">
  <link rel="stylesheet" href="css/animations.css">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
    rel="stylesheet">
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

    .accommodation-location {
      display: flex;
      align-items: center;
      gap: 0.5rem;
      color: #64748b;
      margin-bottom: 1rem;
      font-size: 0.95rem;
    }

    .accommodation-description {
      color: #64748b;
      line-height: 1.6;
      margin-bottom: 1.5rem;
      font-size: 0.95rem;
    }

    .accommodation-features {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 0.75rem;
      margin-bottom: 1.5rem;
    }

    .feature {
      display: flex;
      align-items: center;
      gap: 0.5rem;
      font-size: 0.9rem;
      color: #64748b;
    }

    .feature i {
      color: #667eea;
      font-size: 0.875rem;
    }

    .accommodation-rating {
      display: flex;
      align-items: center;
      gap: 0.5rem;
      margin-bottom: 1rem;
    }

    .rating-stars {
      display: flex;
      gap: 0.125rem;
      color: #fbbf24;
    }

    .rating-value {
      font-weight: 600;
      color: #1e293b;
    }

    .reviews-count {
      color: #64748b;
      font-size: 0.875rem;
    }

    .accommodation-price {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-top: 1.5rem;
      padding-top: 1.5rem;
      border-top: 1px solid #e2e8f0;
    }

    .price-amount {
      font-size: 1.75rem;
      font-weight: 700;
      color: #667eea;
    }

    .price-label {
      font-size: 0.875rem;
      color: #64748b;
    }

    .book-button {
      background: linear-gradient(135deg, #667eea, #764ba2);
      color: white;
      border: none;
      padding: 0.75rem 1.5rem;
      border-radius: 12px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
      display: inline-flex;
      align-items: center;
      gap: 0.5rem;
      font-family: 'Poppins', sans-serif;
      font-size: 0.95rem;
      box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
      min-height: 44px; /* Touch-friendly */
    }

    .book-button:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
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

    @keyframes float {
      0%,
      100% {
        transform: translateY(0px);
      }

      50% {
        transform: translateY(-10px);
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
    <section class="accommodation-hero">
      <div class="hero-content">
        <h1 class="hero-title">Premium Accommodations</h1>
        <p class="hero-subtitle">Discover our handpicked selection of luxury hotels, resorts, and unique stays around the world</p>
      </div>
    </section>

    <!-- Accommodation Listings -->
    <div class="container">
      <!-- Accommodation Card 1 -->
      <div class="accommodation-card">
        <div class="card-image">
          <img src="Assets/HOTEL.avif" alt="Luxury Hotel">
          <div class="card-badge">
            <i class="fas fa-crown"></i> Luxury
          </div>
        </div>
        <div class="card-content">
          <h3 class="accommodation-title">
            <i class="fas fa-hotel"></i>
            Grand Palace Hotel
          </h3>
          <div class="accommodation-location">
            <i class="fas fa-map-marker-alt"></i>
            Paris, France
          </div>
          <p class="accommodation-description">
            Experience unparalleled luxury at our flagship hotel in the heart of Paris. 
            Featuring stunning views of the Eiffel Tower and world-class amenities.
          </p>
          <div class="accommodation-features">
            <div class="feature">
              <i class="fas fa-wifi"></i>
              Free WiFi
            </div>
            <div class="feature">
              <i class="fas fa-swimming-pool"></i>
              Pool
            </div>
            <div class="feature">
              <i class="fas fa-spa"></i>
              Spa
            </div>
            <div class="feature">
              <i class="fas fa-utensils"></i>
              Restaurant
            </div>
          </div>
          <div class="accommodation-rating">
            <div class="rating-stars">
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star-half-alt"></i>
            </div>
            <span class="rating-value">4.7</span>
            <span class="reviews-count">(324 reviews)</span>
          </div>
          <div class="accommodation-price">
            <div>
              <div class="price-amount">$299</div>
              <div class="price-label">per night</div>
            </div>
            <button class="book-button">
              <i class="fas fa-calendar-check"></i>
              Book Now
            </button>
          </div>
        </div>
      </div>

      <!-- Accommodation Card 2 -->
      <div class="accommodation-card">
        <div class="card-image">
          <img src="Assets/t1.webp" alt="Beach Resort">
          <div class="card-badge">
            <i class="fas fa-umbrella-beach"></i> Beachfront
          </div>
        </div>
        <div class="card-content">
          <h3 class="accommodation-title">
            <i class="fas fa-umbrella-beach"></i>
            Paradise Beach Resort
          </h3>
          <div class="accommodation-location">
            <i class="fas fa-map-marker-alt"></i>
            Bali, Indonesia
          </div>
          <p class="accommodation-description">
            Wake up to stunning ocean views at our beachfront resort in Bali. 
            Private villas with infinity pools and direct beach access.
          </p>
          <div class="accommodation-features">
            <div class="feature">
              <i class="fas fa-wifi"></i>
              Free WiFi
            </div>
            <div class="feature">
              <i class="fas fa-swimming-pool"></i>
              Pool
            </div>
            <div class="feature">
              <i class="fas fa-spa"></i>
              Spa
            </div>
            <div class="feature">
              <i class="fas fa-concierge-bell"></i>
              Concierge
            </div>
          </div>
          <div class="accommodation-rating">
            <div class="rating-stars">
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="far fa-star"></i>
            </div>
            <span class="rating-value">4.5</span>
            <span class="reviews-count">(278 reviews)</span>
          </div>
          <div class="accommodation-price">
            <div>
              <div class="price-amount">$189</div>
              <div class="price-label">per night</div>
            </div>
            <button class="book-button">
              <i class="fas fa-calendar-check"></i>
              Book Now
            </button>
          </div>
        </div>
      </div>

      <!-- Accommodation Card 3 -->
      <div class="accommodation-card">
        <div class="card-image">
          <img src="Assets/newyork1.jpg" alt="City Hotel">
          <div class="card-badge">
            <i class="fas fa-city"></i> City Center
          </div>
        </div>
        <div class="card-content">
          <h3 class="accommodation-title">
            <i class="fas fa-building"></i>
            Metropolitan Suites
          </h3>
          <div class="accommodation-location">
            <i class="fas fa-map-marker-alt"></i>
            New York, USA
          </div>
          <p class="accommodation-description">
            Modern luxury in the heart of Manhattan. 
            Stylish suites with panoramic city views and premium amenities.
          </p>
          <div class="accommodation-features">
            <div class="feature">
              <i class="fas fa-wifi"></i>
              Free WiFi
            </div>
            <div class="feature">
              <i class="fas fa-dumbbell"></i>
              Gym
            </div>
            <div class="feature">
              <i class="fas fa-concierge-bell"></i>
              Concierge
            </div>
            <div class="feature">
              <i class="fas fa-utensils"></i>
              Room Service
            </div>
          </div>
          <div class="accommodation-rating">
            <div class="rating-stars">
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
              <i class="fas fa-star"></i>
            </div>
            <span class="rating-value">4.8</span>
            <span class="reviews-count">(412 reviews)</span>
          </div>
          <div class="accommodation-price">
            <div>
              <div class="price-amount">$349</div>
              <div class="price-label">per night</div>
            </div>
            <button class="book-button">
              <i class="fas fa-calendar-check"></i>
              Book Now
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Include Footer -->
  <jsp:include page="Footer.jsp" />

  <script>
    // Add hover effects to cards
    document.addEventListener('DOMContentLoaded', function() {
      const cards = document.querySelectorAll('.accommodation-card');
      
      cards.forEach(card => {
        card.addEventListener('mouseenter', function() {
          this.style.transform = 'translateY(-12px)';
        });
        
        card.addEventListener('mouseleave', function() {
          this.style.transform = 'translateY(0)';
        });
      });
      
      // Add click events to book buttons
      const bookButtons = document.querySelectorAll('.book-button');
      bookButtons.forEach(button => {
        button.addEventListener('click', function() {
          // Add loading state
          const originalText = this.innerHTML;
          this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
          this.disabled = true;
          
          // Simulate booking process
          setTimeout(() => {
            this.innerHTML = originalText;
            this.disabled = false;
            alert('Booking request sent! You will be redirected to the booking page.');
            window.location.href = 'Booking.jsp';
          }, 1500);
        });
      });
    });
  </script>
</body>

</html>