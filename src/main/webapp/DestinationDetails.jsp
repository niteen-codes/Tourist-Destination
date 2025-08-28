<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="Navigation.jsp"/>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Discover Amazing Destinations - TouristDestination</title>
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
  border: 2px solid rgba(255, 255, 255, 0.8);
}

.gallery-dot.active {
  background: white;
  transform: scale(1.2);
}

.gallery-arrows {
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  background: rgba(255, 255, 255, 0.2);
  backdrop-filter: blur(10px);
  border: none;
  color: white;
  width: 50px;
  height: 50px;
  border-radius: 50%;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.2rem;
  z-index: 3;
}

.gallery-arrows:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: translateY(-50%) scale(1.1);
}

.gallery-prev {
  left: 1rem;
}

.gallery-next {
  right: 1rem;
}

/* Card Content */
.card-content {
  padding: 2rem;
  position: relative;
  z-index: 2;
}

.destination-title {
  font-size: 1.75rem;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 0.5rem;
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.destination-icon {
  width: 40px;
  height: 40px;
  background: linear-gradient(135deg, #667eea, #764ba2);
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
  font-size: 1.2rem;
}

.destination-description {
  color: #64748b;
  line-height: 1.6;
  margin-bottom: 1.5rem;
  font-size: 1rem;
}

/* Features */
.destination-features {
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
  border: 1px solid rgba(102, 126, 234, 0.2);
}

/* Rating */
.destination-rating {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  margin-bottom: 1.5rem;
}

.stars {
  display: flex;
  gap: 0.25rem;
}

.star {
  color: #fbbf24;
  font-size: 1.1rem;
}

.rating-text {
  color: #64748b;
  font-size: 0.9rem;
}

/* Action Button */
.destination-button {
  width: 100%;
  padding: 1rem;
  background: linear-gradient(135deg, #667eea, #764ba2);
  color: white;
  border: none;
  border-radius: 12px;
  font-family: 'Poppins', sans-serif;
  font-weight: 600;
  font-size: 1rem;
  cursor: pointer;
  transition: all 0.3s ease;
  position: relative;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 0.75rem;
}

.destination-button::before {
  content: '';
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: left 0.5s ease;
}

.destination-button:hover::before {
  left: 100%;
}

.destination-button:hover {
  transform: translateY(-2px);
  box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
}

/* Premium Modal */
.premium-modal {
  display: none;
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: rgba(0, 0, 0, 0.8);
  backdrop-filter: blur(5px);
  z-index: 9999;
  animation: fadeIn 0.3s ease;
  overflow-y: auto;
}

.modal-content {
  background: white;
  max-width: 900px;
  margin: 2rem auto;
  border-radius: 24px;
  overflow: hidden;
  position: relative;
  animation: modalSlideIn 0.4s ease;
  box-shadow: 0 25px 50px rgba(0, 0, 0, 0.3);
}

.modal-header {
  position: relative;
  height: 400px;
  overflow: hidden;
}

.modal-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.modal-close {
  position: absolute;
  top: 1.5rem;
  right: 1.5rem;
  background: rgba(255, 255, 255, 0.2);
  backdrop-filter: blur(10px);
  border: none;
  color: white;
  width: 50px;
  height: 50px;
  border-radius: 50%;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
}

.modal-close:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: scale(1.1);
}

.modal-body {
  padding: 3rem;
}

.modal-title {
  font-size: 2.5rem;
  font-weight: 700;
  color: #1e293b;
  margin-bottom: 1rem;
  display: flex;
  align-items: center;
  gap: 1rem;
}

.modal-description {
  color: #64748b;
  line-height: 1.7;
  font-size: 1.1rem;
  margin-bottom: 2rem;
}

.modal-features {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.modal-feature {
  display: flex;
  align-items: center;
  gap: 1rem;
  padding: 1rem;
  background: rgba(102, 126, 234, 0.05);
  border-radius: 12px;
  border-left: 4px solid #667eea;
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
  font-size: 1.3rem;
  flex-shrink: 0;
}

.feature-content h4 {
  color: #1e293b;
  font-weight: 600;
  margin-bottom: 0.25rem;
}

.feature-content p {
  color: #64748b;
  font-size: 0.9rem;
}

/* Responsive Design */
@media (max-width: 768px) {
  .destinations-hero {
    padding: clamp(3rem, 8vw, 6rem) clamp(0.8rem, 2vw, 1rem) clamp(2rem, 4vw, 3rem);
  }
  
  .destinations-container {
    padding: clamp(1.5rem, 4vw, 2rem) clamp(0.8rem, 2vw, 1rem);
  }
  
  .destinations-grid {
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }
  
  .modal-content {
    margin: 0.8rem;
    border-radius: 16px;
  }
  
  .modal-body {
    padding: 1.5rem;
  }
  
  .modal-title {
    font-size: 1.8rem;
    flex-direction: column;
    align-items: flex-start;
    gap: 0.8rem;
  }
  
  .modal-features {
    grid-template-columns: 1fr;
    gap: 1rem;
  }
}

@media (max-width: 480px) {
  .destinations-hero {
    padding: 2.5rem 0.5rem 1.5rem;
  }
  
  .hero-title {
    font-size: 1.6rem;
    flex-direction: column;
    gap: 0.6rem;
  }
  
  .destinations-container {
    padding: 1rem 0.5rem;
  }
  
  .image-gallery {
    height: 200px;
  }
  
  .gallery-arrows {
    width: 35px;
    height: 35px;
    font-size: 0.9rem;
  }
  
  .gallery-prev {
    left: 0.5rem;
  }
  
  .gallery-next {
    right: 0.5rem;
  }
  
  .card-content {
    padding: 1.2rem;
  }
  
  .destination-title {
    font-size: 1.2rem;
    flex-direction: column;
    align-items: flex-start;
    gap: 0.6rem;
  }
  
  .destination-icon {
    width: 32px;
    height: 32px;
    font-size: 1rem;
  }
  
  .destination-button {
    padding: 0.8rem;
    font-size: 0.9rem;
    min-height: 44px;
  }
  
  .modal-content {
    margin: 0.5rem;
    border-radius: 12px;
  }
  
  .modal-header {
    height: 200px;
  }
  
  .modal-close {
    width: 35px;
    height: 35px;
    font-size: 1.1rem;
    top: 0.8rem;
    right: 0.8rem;
  }
  
  .modal-body {
    padding: 1.2rem;
  }
  
  .modal-title {
    font-size: 1.5rem;
  }
  
  .modal-feature {
    padding: 0.8rem;
    gap: 0.8rem;
  }
  
  .feature-icon {
    width: 40px;
    height: 40px;
    font-size: 1.1rem;
  }
}

/* Touch and Hover Interactions */
@media (hover: none) {
  .destination-card:hover {
    transform: none;
  }
  
  .destination-button:hover {
    transform: none;
  }
  
  .gallery-arrows:hover {
    transform: translateY(-50%);
  }
  
  .destination-card:active {
    transform: scale(0.98);
    transition: transform 0.1s ease;
  }
  
  .destination-button:active {
    transform: scale(0.98);
    transition: transform 0.1s ease;
  }
}

/* Improved Focus States for Accessibility */
.destination-button:focus {
  outline: 2px solid #667eea;
  outline-offset: 2px;
}

.gallery-arrows:focus {
  outline: 2px solid #667eea;
  outline-offset: 2px;
}

.modal-close:focus {
  outline: 2px solid #667eea;
  outline-offset: 2px;
}

/* Animations */
@keyframes modalSlideIn {
  from {
    opacity: 0;
    transform: translateY(50px) scale(0.9);
  }
  to {
    opacity: 1;
    transform: translateY(0) scale(1);
  }
}

@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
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

</style>
</head>
<body>
    <!-- Hero Section -->
    <section class="destinations-hero">
        <div class="hero-content">
            <h1 class="hero-title">
                <i class="fas fa-globe-americas"></i>
                Discover Amazing Destinations
            </h1>
            <p class="hero-subtitle">
                Explore breathtaking locations around the world and create memories that will last a lifetime
            </p>
        </div>
    </section>

    <!-- Main Container -->
    <div class="destinations-container">
        <div class="section-header">
            <h2 class="section-title">Popular Destinations</h2>
            <p class="section-subtitle">
                Handpicked destinations that offer unique experiences, cultural richness, and unforgettable adventures
            </p>
        </div>

        <!-- Destinations Grid -->
        <div class="destinations-grid">
            <!-- Paris Card -->
            <div class="destination-card" data-destination="paris">
                <div class="image-gallery">
                    <div class="gallery-main">
                        <img src="Assets/paris.webp" alt="Paris Eiffel Tower" class="gallery-image active">
                        <img src="Assets/paris1.avif" alt="Paris Streets" class="gallery-image">
                        <img src="Assets/paris2.jpg" alt="Paris Architecture" class="gallery-image">
                    </div>
                    <button class="gallery-arrows gallery-prev"><i class="fas fa-chevron-left"></i></button>
                    <button class="gallery-arrows gallery-next"><i class="fas fa-chevron-right"></i></button>
                    <div class="gallery-nav">
                        <span class="gallery-dot active"></span>
                        <span class="gallery-dot"></span>
                        <span class="gallery-dot"></span>
                    </div>
                </div>
                
                <div class="card-content">
                    <h3 class="destination-title">
                        <div class="destination-icon"><i class="fas fa-monument"></i></div>
                        Paris, France
                    </h3>
                    
                    <div class="destination-rating">
                        <div class="stars">
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                        </div>
                        <span class="rating-text">4.9 (2,847 reviews)</span>
                    </div>
                    
                    <p class="destination-description">
                        Known as the "City of Love", Paris captivates with its iconic landmarks like the Eiffel Tower, 
                        Notre-Dame Cathedral, and world-renowned Louvre Museum. Experience romance, art, and exquisite cuisine.
                    </p>
                    
                    <div class="destination-features">
                        <span class="feature-tag"><i class="fas fa-camera"></i> Photography</span>
                        <span class="feature-tag"><i class="fas fa-utensils"></i> Fine Dining</span>
                        <span class="feature-tag"><i class="fas fa-palette"></i> Art & Culture</span>
                        <span class="feature-tag"><i class="fas fa-heart"></i> Romance</span>
                    </div>
                    
                    <button class="destination-button" onclick="openDestinationModal('paris')">
                        <i class="fas fa-plane-departure"></i>
                        Explore Paris
                    </button>
                </div>
            </div>

            <!-- New York Card -->
            <div class="destination-card" data-destination="newyork">
                <div class="image-gallery">
                    <div class="gallery-main">
                        <img src="Assets/Newyork.jpg" alt="New York Skyline" class="gallery-image active">
                        <img src="Assets/newyork1.jpg" alt="Times Square" class="gallery-image">
                        <img src="Assets/ctp.jpg" alt="Central Park" class="gallery-image">
                    </div>
                    <button class="gallery-arrows gallery-prev"><i class="fas fa-chevron-left"></i></button>
                    <button class="gallery-arrows gallery-next"><i class="fas fa-chevron-right"></i></button>
                    <div class="gallery-nav">
                        <span class="gallery-dot active"></span>
                        <span class="gallery-dot"></span>
                        <span class="gallery-dot"></span>
                    </div>
                </div>
                
                <div class="card-content">
                    <h3 class="destination-title">
                        <div class="destination-icon"><i class="fas fa-city"></i></div>
                        New York City, USA
                    </h3>
                    
                    <div class="destination-rating">
                        <div class="stars">
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                        </div>
                        <span class="rating-text">4.8 (3,256 reviews)</span>
                    </div>
                    
                    <p class="destination-description">
                        The "Big Apple" never sleeps! Experience the energy of Times Square, the serenity of Central Park, 
                        and the majesty of the Statue of Liberty in this vibrant metropolis.
                    </p>
                    
                    <div class="destination-features">
                        <span class="feature-tag"><i class="fas fa-building"></i> Skyscrapers</span>
                        <span class="feature-tag"><i class="fas fa-theater-masks"></i> Broadway</span>
                        <span class="feature-tag"><i class="fas fa-shopping-bag"></i> Shopping</span>
                        <span class="feature-tag"><i class="fas fa-music"></i> Nightlife</span>
                    </div>
                    
                    <button class="destination-button" onclick="openDestinationModal('newyork')">
                        <i class="fas fa-plane-departure"></i>
                        Explore New York
                    </button>
                </div>
            </div>

            <!-- Tokyo Card -->
            <div class="destination-card" data-destination="tokyo">
                <div class="image-gallery">
                    <div class="gallery-main">
                        <img src="Assets/Tokyo.jpg" alt="Tokyo Modern" class="gallery-image active">
                        <img src="Assets/tokyo1.jpg" alt="Tokyo Traditional" class="gallery-image">
                        <img src="Assets/tokyp2.jpg" alt="Tokyo Night" class="gallery-image">
                    </div>
                    <button class="gallery-arrows gallery-prev"><i class="fas fa-chevron-left"></i></button>
                    <button class="gallery-arrows gallery-next"><i class="fas fa-chevron-right"></i></button>
                    <div class="gallery-nav">
                        <span class="gallery-dot active"></span>
                        <span class="gallery-dot"></span>
                        <span class="gallery-dot"></span>
                    </div>
                </div>
                
                <div class="card-content">
                    <h3 class="destination-title">
                        <div class="destination-icon"><i class="fas fa-torii-gate"></i></div>
                        Tokyo, Japan
                    </h3>
                    
                    <div class="destination-rating">
                        <div class="stars">
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                            <i class="fas fa-star star"></i>
                        </div>
                        <span class="rating-text">4.9 (1,982 reviews)</span>
                    </div>
                    
                    <p class="destination-description">
                        Experience the perfect blend of traditional culture and cutting-edge technology. From ancient temples 
                        to futuristic skyscrapers, Tokyo offers an unforgettable journey through time.
                    </p>
                    
                    <div class="destination-features">
                        <span class="feature-tag"><i class="fas fa-fan"></i> Culture</span>
                        <span class="feature-tag"><i class="fas fa-robot"></i> Technology</span>
                        <span class="feature-tag"><i class="fas fa-fish"></i> Sushi</span>
                        <span class="feature-tag"><i class="fas fa-leaf"></i> Gardens</span>
                    </div>
                    
                    <button class="destination-button" onclick="openDestinationModal('tokyo')">
                        <i class="fas fa-plane-departure"></i>
                        Explore Tokyo
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Premium Modals -->
    <div id="parisModal" class="premium-modal">
        <div class="modal-content">
            <div class="modal-header">
                <img src="Assets/paris1.avif" alt="Paris" class="modal-image">
                <button class="modal-close" onclick="closeDestinationModal('paris')">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <h2 class="modal-title">
                    <i class="fas fa-monument"></i>
                    Paris, France - City of Love
                </h2>
                <p class="modal-description">
                    Immerse yourself in the romantic atmosphere of Paris, where every corner tells a story of love, art, and history. 
                    From the iconic Eiffel Tower to the charming Montmartre district, Paris offers an unparalleled cultural experience 
                    with world-class museums, exquisite cuisine, and timeless architecture.
                </p>
                
                <div class="modal-features">
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-monument"></i></div>
                        <div class="feature-content">
                            <h4>Iconic Landmarks</h4>
                            <p>Eiffel Tower, Arc de Triomphe, Notre-Dame</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-palette"></i></div>
                        <div class="feature-content">
                            <h4>World-Class Museums</h4>
                            <p>Louvre, Musée d'Orsay, Pompidou Centre</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-utensils"></i></div>
                        <div class="feature-content">
                            <h4>Culinary Excellence</h4>
                            <p>Michelin-starred restaurants, patisseries, cafés</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-shopping-bag"></i></div>
                        <div class="feature-content">
                            <h4>Fashion Capital</h4>
                            <p>Champs-Élysées, luxury boutiques, designer stores</p>
                        </div>
                    </div>
                </div>
                
                <a href="Login.jsp" style="text-decoration: none;">
                    <button class="destination-button">
                        <i class="fas fa-heart"></i>
                        Plan Your Romantic Getaway
                    </button>
                </a>
            </div>
        </div>
    </div>

    <div id="newyorkModal" class="premium-modal">
        <div class="modal-content">
            <div class="modal-header">
                <img src="Assets/newyork1.jpg" alt="New York" class="modal-image">
                <button class="modal-close" onclick="closeDestinationModal('newyork')">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <h2 class="modal-title">
                    <i class="fas fa-city"></i>
                    New York City - The Big Apple
                </h2>
                <p class="modal-description">
                    Experience the city that never sleeps! New York City pulses with energy 24/7, offering world-class entertainment, 
                    diverse neighborhoods, iconic skylines, and endless opportunities for adventure. From Broadway shows to rooftop bars, 
                    NYC delivers unforgettable experiences at every turn.
                </p>
                
                <div class="modal-features">
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-building"></i></div>
                        <div class="feature-content">
                            <h4>Iconic Skyline</h4>
                            <p>Empire State, One World Trade, Chrysler Building</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-theater-masks"></i></div>
                        <div class="feature-content">
                            <h4>Broadway Shows</h4>
                            <p>World-famous musicals, off-Broadway productions</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-tree"></i></div>
                        <div class="feature-content">
                            <h4>Urban Oases</h4>
                            <p>Central Park, High Line, Brooklyn Bridge Park</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-pizza-slice"></i></div>
                        <div class="feature-content">
                            <h4>Culinary Scene</h4>
                            <p>Food trucks, fine dining, diverse cuisines</p>
                        </div>
                    </div>
                </div>
                
                <a href="Login.jsp" style="text-decoration: none;">
                    <button class="destination-button">
                        <i class="fas fa-apple-alt"></i>
                        Explore The Big Apple
                    </button>
                </a>
            </div>
        </div>
    </div>

    <div id="tokyoModal" class="premium-modal">
        <div class="modal-content">
            <div class="modal-header">
                <img src="Assets/tokyo1.jpg" alt="Tokyo" class="modal-image">
                <button class="modal-close" onclick="closeDestinationModal('tokyo')">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <h2 class="modal-title">
                    <i class="fas fa-torii-gate"></i>
                    Tokyo, Japan - Future Meets Tradition
                </h2>
                <p class="modal-description">
                    Discover a city where ancient traditions harmoniously blend with cutting-edge innovation. Tokyo offers a sensory 
                    overload of experiences - from serene temple gardens to neon-lit districts, from traditional tea ceremonies to 
                    robot restaurants. It's a journey through time in the world's most fascinating metropolis.
                </p>
                
                <div class="modal-features">
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-torii-gate"></i></div>
                        <div class="feature-content">
                            <h4>Sacred Temples</h4>
                            <p>Senso-ji, Meiji Shrine, traditional gardens</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-robot"></i></div>
                        <div class="feature-content">
                            <h4>Tech Innovation</h4>
                            <p>Robot cafés, digital art museums, gaming centers</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-fish"></i></div>
                        <div class="feature-content">
                            <h4>Culinary Art</h4>
                            <p>Sushi masters, ramen shops, Michelin dining</p>
                        </div>
                    </div>
                    <div class="modal-feature">
                        <div class="feature-icon"><i class="fas fa-shopping-cart"></i></div>
                        <div class="feature-content">
                            <h4>Unique Shopping</h4>
                            <p>Shibuya, Harajuku, traditional markets</p>
                        </div>
                    </div>
                </div>
                
                <a href="Login.jsp" style="text-decoration: none;">
                    <button class="destination-button">
                        <i class="fas fa-yen-sign"></i>
                        Experience Modern Japan
                    </button>
                </a>
            </div>
        </div>
    </div>

    <script>
    // Image Gallery Functionality
    document.addEventListener('DOMContentLoaded', function() {
        initializeGalleries();
        setupScrollAnimations();
    });
    
    function initializeGalleries() {
        const galleries = document.querySelectorAll('.destination-card');
        
        galleries.forEach(card => {
            const images = card.querySelectorAll('.gallery-image');
            const dots = card.querySelectorAll('.gallery-dot');
            const prevBtn = card.querySelector('.gallery-prev');
            const nextBtn = card.querySelector('.gallery-next');
            
            let currentIndex = 0;
            
            // Auto-rotate images
            const autoRotate = setInterval(() => {
                currentIndex = (currentIndex + 1) % images.length;
                updateGallery(images, dots, currentIndex);
            }, 4000);
            
            // Pause auto-rotate on hover
            card.addEventListener('mouseenter', () => clearInterval(autoRotate));
            
            // Dot navigation
            dots.forEach((dot, index) => {
                dot.addEventListener('click', (e) => {
                    e.stopPropagation();
                    currentIndex = index;
                    updateGallery(images, dots, currentIndex);
                });
            });
            
            // Arrow navigation
            prevBtn.addEventListener('click', (e) => {
                e.stopPropagation();
                currentIndex = currentIndex === 0 ? images.length - 1 : currentIndex - 1;
                updateGallery(images, dots, currentIndex);
            });
            
            nextBtn.addEventListener('click', (e) => {
                e.stopPropagation();
                currentIndex = (currentIndex + 1) % images.length;
                updateGallery(images, dots, currentIndex);
            });
        });
    }
    
    function updateGallery(images, dots, activeIndex) {
        images.forEach((img, index) => {
            img.classList.toggle('active', index === activeIndex);
        });
        
        dots.forEach((dot, index) => {
            dot.classList.toggle('active', index === activeIndex);
        });
    }
    
    // Modal Functions
    function openDestinationModal(destination) {
        const modal = document.getElementById(destination + 'Modal');
        modal.style.display = 'block';
        document.body.style.overflow = 'hidden';
        
        // Add entrance animation
        setTimeout(() => {
            modal.querySelector('.modal-content').style.transform = 'translateY(0) scale(1)';
        }, 10);
    }
    
    function closeDestinationModal(destination) {
        const modal = document.getElementById(destination + 'Modal');
        const modalContent = modal.querySelector('.modal-content');
        
        // Add exit animation
        modalContent.style.transform = 'translateY(-50px) scale(0.9)';
        
        setTimeout(() => {
            modal.style.display = 'none';
            document.body.style.overflow = 'auto';
        }, 300);
    }
    
    // Close modal on backdrop click
    document.querySelectorAll('.premium-modal').forEach(modal => {
        modal.addEventListener('click', function(e) {
            if (e.target === this) {
                const destination = this.id.replace('Modal', '');
                closeDestinationModal(destination);
            }
        });
    });
    
    // Escape key to close modal
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            document.querySelectorAll('.premium-modal').forEach(modal => {
                if (modal.style.display === 'block') {
                    const destination = modal.id.replace('Modal', '');
                    closeDestinationModal(destination);
                }
            });
        }
    });
    
    // Scroll animations
    function setupScrollAnimations() {
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };
        
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.animationDelay = `${Math.random() * 0.3}s`;
                    entry.target.classList.add('animate-fade-in');
                }
            });
        }, observerOptions);
        
        document.querySelectorAll('.destination-card').forEach(card => {
            observer.observe(card);
        });
    }
    
    // Smooth scrolling for anchor links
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
    </script>
</body>
</html>