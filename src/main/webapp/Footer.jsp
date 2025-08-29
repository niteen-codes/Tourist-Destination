<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
  /* Footer Styles */
  .site-footer {
    background: #f8fafc;
    padding: 2rem 1rem;
    text-align: center;
    border-top: 1px solid #e2e8f0;
    margin-top: auto;
  }

  .footer-content {
    max-width: 1200px;
    margin: 0 auto;
  }

  .footer-logo {
    font-size: 1.5rem;
    font-weight: 700;
    margin-bottom: 1rem;
    background: linear-gradient(135deg, #667eea, #764ba2);
    -webkit-background-clip: text;
    background-clip: text;
    -webkit-text-fill-color: transparent;
  }

  .footer-links {
    display: flex;
    justify-content: center;
    gap: 2rem;
    margin-bottom: 1rem;
    flex-wrap: wrap;
  }

  .footer-link {
    color: #64748b;
    text-decoration: none;
    transition: color 0.3s ease;
    font-size: 0.9rem;
  }

  .footer-link:hover {
    color: #667eea;
  }

  .footer-copyright {
    color: #94a3b8;
    font-size: 0.875rem;
  }

  /* Responsive Adjustments */
  @media (max-width: 768px) {
    .site-footer {
      padding: 1.5rem 1rem;
    }
    
    .footer-links {
      flex-direction: column;
      gap: 1rem;
    }
    
    .footer-logo {
      font-size: 1.25rem;
    }
  }

  @media (max-width: 480px) {
    .site-footer {
      padding: 1.25rem 0.5rem;
    }
    
    .footer-content {
      padding: 0 0.5rem;
    }
  }
</style>

<!-- Footer -->
<footer class="site-footer">
  <div class="footer-content">
    <div class="footer-logo">TouristDestination</div>
    <div class="footer-links">
      <a href="HomePage.jsp" class="footer-link">Home</a>
      <a href="DestinationDetails.jsp" class="footer-link">Destinations</a>
      <a href="accomodationListing.jsp" class="footer-link">Accommodations</a>
      <a href="TransportationOptions.jsp" class="footer-link">Transportation</a>
      <a href="Contact.jsp" class="footer-link">Contact</a>
    </div>
    <p class="footer-copyright">&copy; 2025 TouristDestination. All rights reserved.</p>
  </div>
</footer>