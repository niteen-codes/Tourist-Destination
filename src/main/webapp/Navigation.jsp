<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tourist Destination Navigation</title>
<link rel="stylesheet" href="css/premium-style.css">
<link rel="stylesheet" href="css/animations.css">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
/* Premium Navigation Styles */
.premium-navbar {
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
    padding: 0;
    position: sticky;
    top: 0;
    z-index: 1000;
    transition: all 0.3s ease;
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
}

.premium-navbar.scrolled {
    background: rgba(255, 255, 255, 0.98);
    box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
}

.navbar-container {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 clamp(1rem, 4vw, 2rem);
    display: flex;
    align-items: center;
    justify-content: space-between;
    height: clamp(70px, 12vw, 80px);
    position: relative;
}

.navbar-brand {
    display: flex;
    align-items: center;
    gap: clamp(0.6rem, 2vw, 0.75rem);
    text-decoration: none;
    transition: all 0.3s ease;
    z-index: 1001;
}

.brand-icon {
    width: clamp(35px, 8vw, 45px);
    height: clamp(35px, 8vw, 45px);
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: clamp(10px, 2vw, 12px);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: clamp(1.2rem, 3vw, 1.5rem);
    animation: float 3s ease-in-out infinite;
    min-width: 35px;
    min-height: 35px;
}

.brand-text {
    font-size: clamp(1.2rem, 4vw, 1.75rem);
    font-weight: 700;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    -webkit-background-clip: text;
    background-clip: text;
    -webkit-text-fill-color: transparent;
    letter-spacing: -0.5px;
    line-height: 1.2;
}

@media (max-width: 480px) {
    .brand-text {
        display: none;
    }
}

.navbar-nav {
    display: flex;
    list-style: none;
    align-items: center;
    gap: clamp(0.3rem, 1vw, 0.5rem);
    margin: 0;
    padding: 0;
}

.nav-item {
    position: relative;
}

.nav-link {
    color: #475569;
    text-decoration: none;
    font-weight: 500;
    font-size: clamp(0.85rem, 2vw, 0.95rem);
    padding: clamp(0.6rem, 2vw, 0.75rem) clamp(1rem, 2.5vw, 1.25rem);
    border-radius: clamp(8px, 2vw, 12px);
    transition: all 0.3s ease;
    position: relative;
    overflow: hidden;
    display: flex;
    align-items: center;
    gap: clamp(0.4rem, 1vw, 0.5rem);
    white-space: nowrap;
    min-height: 44px; /* Touch-friendly minimum */
}

.nav-link::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(102, 126, 234, 0.1), transparent);
    transition: left 0.5s ease;
}

.nav-link:hover::before {
    left: 100%;
}

.nav-link:hover {
    color: #667eea;
    background: rgba(102, 126, 234, 0.08);
    transform: translateY(-2px);
}

.nav-link.active {
    color: #667eea;
    background: rgba(102, 126, 234, 0.12);
    font-weight: 600;
}

.nav-link i {
    font-size: clamp(0.8rem, 1.8vw, 0.9rem);
    opacity: 0.8;
}

.user-menu {
    display: flex;
    align-items: center;
    gap: clamp(0.8rem, 2vw, 1rem);
}

.user-avatar {
    width: clamp(35px, 7vw, 40px);
    height: clamp(35px, 7vw, 40px);
    border-radius: 50%;
    background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-weight: 600;
    font-size: clamp(0.8rem, 1.8vw, 0.9rem);
    cursor: pointer;
    transition: all 0.3s ease;
    min-width: 35px;
    min-height: 35px;
}

.user-avatar:hover {
    transform: scale(1.1);
    box-shadow: 0 8px 25px rgba(240, 147, 251, 0.3);
}

.mobile-menu-btn {
    display: none;
    flex-direction: column;
    gap: 4px;
    background: none;
    border: none;
    cursor: pointer;
    padding: clamp(0.4rem, 1vw, 0.5rem);
    z-index: 1001;
    border-radius: 8px;
    transition: all 0.3s ease;
    min-width: 44px;
    min-height: 44px;
    align-items: center;
    justify-content: center;
}

.mobile-menu-line {
    width: clamp(22px, 5vw, 25px);
    height: 3px;
    background: #475569;
    border-radius: 2px;
    transition: all 0.3s ease;
}

.mobile-menu-btn.active .mobile-menu-line:nth-child(1) {
    transform: rotate(45deg) translate(6px, 6px);
}

.mobile-menu-btn.active .mobile-menu-line:nth-child(2) {
    opacity: 0;
}

.mobile-menu-btn.active .mobile-menu-line:nth-child(3) {
    transform: rotate(-45deg) translate(6px, -6px);
}

/* Enhanced Mobile Responsive */
@media (max-width: 768px) {
    .navbar-container {
        padding: 0 1rem;
        height: 65px;
    }
    
    .brand-text {
        font-size: 1.3rem;
    }
    
    .brand-icon {
        width: 35px;
        height: 35px;
        font-size: 1.2rem;
    }
    
    .mobile-menu-btn {
        display: flex;
    }
    
    .navbar-nav {
        position: fixed;
        top: 65px;
        left: 0;
        right: 0;
        bottom: 0;
        background: rgba(255, 255, 255, 0.98);
        backdrop-filter: blur(20px);
        flex-direction: column;
        padding: clamp(1.5rem, 4vw, 2rem) clamp(1rem, 3vw, 1.5rem);
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
        transform: translateX(-100%);
        opacity: 0;
        visibility: hidden;
        transition: all 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94);
        gap: 0.5rem;
        justify-content: flex-start;
        align-items: stretch;
        overflow-y: auto;
    }
    
    .navbar-nav.active {
        transform: translateX(0);
        opacity: 1;
        visibility: visible;
    }
    
    .nav-item {
        width: 100%;
    }
    
    .nav-link {
        padding: 1rem 1.2rem;
        border-radius: 12px;
        width: 100%;
        font-size: 1rem;
        justify-content: flex-start;
        background: rgba(102, 126, 234, 0.02);
        border: 1px solid rgba(102, 126, 234, 0.1);
        margin-bottom: 0.3rem;
    }
    
    .nav-link:hover {
        background: rgba(102, 126, 234, 0.08);
        transform: translateX(5px);
    }
    
    .nav-link.active {
        background: rgba(102, 126, 234, 0.12);
        border-color: rgba(102, 126, 234, 0.3);
    }
    
    .user-menu {
        margin-top: 2rem;
        padding-top: 1.5rem;
        border-top: 2px solid rgba(102, 126, 234, 0.1);
        justify-content: center;
        flex-wrap: wrap;
        gap: 1rem;
    }
    
    .user-menu .nav-link {
        margin-bottom: 0;
        flex: 1;
        min-width: 120px;
        justify-content: center;
    }
}

@media (max-width: 480px) {
    .navbar-container {
        padding: 0 0.8rem;
        height: 60px;
    }
    
    .mobile-menu-btn {
        padding: 0.3rem;
    }
    
    .mobile-menu-line {
        width: 20px;
    }
    
    .navbar-nav {
        top: 60px;
        padding: 1.2rem 1rem;
    }
    
    .nav-link {
        padding: 0.9rem 1rem;
        font-size: 0.95rem;
    }
    
    .user-menu {
        margin-top: 1.5rem;
        padding-top: 1.2rem;
    }
    
    .user-menu .nav-link {
        min-width: 100px;
        padding: 0.8rem 1rem;
        font-size: 0.9rem;
    }
}

/* Hide navigation text on very small screens */
@media (max-width: 640px) {
    .navbar-nav:not(.active) .nav-link span {
        display: none;
    }
    
    .navbar-nav:not(.active) .nav-link {
        padding: 0.6rem;
        min-width: 44px;
        justify-content: center;
    }
}

/* Touch and Hover Interactions */
@media (hover: none) {
    .nav-link:hover {
        transform: none;
        background: rgba(102, 126, 234, 0.08);
    }
    
    .user-avatar:hover {
        transform: none;
    }
    
    .nav-link:active {
        transform: scale(0.98);
        transition: transform 0.1s ease;
    }
    
    .user-avatar:active {
        transform: scale(0.95);
        transition: transform 0.1s ease;
    }
}

/* Improved Focus States for Accessibility */
.nav-link:focus {
    outline: 2px solid #667eea;
    outline-offset: 2px;
}

.mobile-menu-btn:focus {
    outline: 2px solid #667eea;
    outline-offset: 2px;
    background: rgba(102, 126, 234, 0.1);
}

/* Mobile Menu Overlay */
.mobile-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(0, 0, 0, 0.5);
    z-index: 999;
    opacity: 0;
    visibility: hidden;
    transition: all 0.3s ease;
}

.mobile-overlay.active {
    opacity: 1;
    visibility: visible;
}

/* Animation for page load */
.navbar-container > * {
    animation: fadeInUp 0.6s ease-out;
}

.nav-item:nth-child(1) { animation-delay: 0.1s; }
.nav-item:nth-child(2) { animation-delay: 0.2s; }
.nav-item:nth-child(3) { animation-delay: 0.3s; }
.nav-item:nth-child(4) { animation-delay: 0.4s; }
.nav-item:nth-child(5) { animation-delay: 0.5s; }

</style>
</head>
<body>
<nav class="premium-navbar" id="navbar">
    <div class="navbar-container">
        <a href="HomePage.jsp" class="navbar-brand">
            <div class="brand-icon">
                <i class="fas fa-map-marked-alt"></i>
            </div>
            <span class="brand-text">TouristDestination</span>
        </a>
        
        <button class="mobile-menu-btn" id="mobileMenuBtn">
            <div class="mobile-menu-line"></div>
            <div class="mobile-menu-line"></div>
            <div class="mobile-menu-line"></div>
        </button>
        
        <ul class="navbar-nav" id="navbarNav">
            <li class="nav-item">
                <a href="HomePage.jsp" class="nav-link">
                    <i class="fas fa-home"></i>
                    <span>Home</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="DestinationDetails.jsp" class="nav-link">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>Destinations</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="accomodationListing.jsp" class="nav-link">
                    <i class="fas fa-bed"></i>
                    <span>Accommodation</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="TransportationOptions.jsp" class="nav-link">
                    <i class="fas fa-plane"></i>
                    <span>Transportation</span>
                </a>
            </li>
            <li class="nav-item">
                <a href="Contact.jsp" class="nav-link">
                    <i class="fas fa-envelope"></i>
                    <span>Contact</span>
                </a>
            </li>
            
            <li class="nav-item">
                <div class="user-menu">
                    <%
                        String username = (String) session.getAttribute("username");
                        if (username != null) {
                    %>
                        <div class="user-avatar" title="Welcome, <%= username %>">
                            <%= username.substring(0, 1).toUpperCase() %>
                        </div>
                        <a href="#" class="nav-link" onclick="logout()">
                            <i class="fas fa-sign-out-alt"></i>
                            <span>Logout</span>
                        </a>
                    <%
                        } else {
                    %>
                        <a href="Login.jsp" class="nav-link">
                            <i class="fas fa-sign-in-alt"></i>
                            <span>Login</span>
                        </a>
                        <a href="CA.jsp" class="nav-link">
                            <i class="fas fa-user-plus"></i>
                            <span>Sign Up</span>
                        </a>
                    <%
                        }
                    %>
                </div>
            </li>
        </ul>
    </div>
</nav>

<script>
// Enhanced Navigation Script with Mobile Optimization
document.addEventListener('DOMContentLoaded', function() {
    const navbar = document.getElementById('navbar');
    const mobileMenuBtn = document.getElementById('mobileMenuBtn');
    const navbarNav = document.getElementById('navbarNav');
    const navLinks = document.querySelectorAll('.nav-link');
    let isMenuOpen = false;
    
    // Create mobile overlay
    const mobileOverlay = document.createElement('div');
    mobileOverlay.className = 'mobile-overlay';
    mobileOverlay.id = 'mobileOverlay';
    document.body.appendChild(mobileOverlay);
    
    // Navbar scroll effect with debouncing
    let ticking = false;
    function updateNavbar() {
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
        ticking = false;
    }
    
    window.addEventListener('scroll', function() {
        if (!ticking) {
            requestAnimationFrame(updateNavbar);
            ticking = true;
        }
    });
    
    // Enhanced mobile menu toggle
    function toggleMobileMenu() {
        isMenuOpen = !isMenuOpen;
        mobileMenuBtn.classList.toggle('active', isMenuOpen);
        navbarNav.classList.toggle('active', isMenuOpen);
        mobileOverlay.classList.toggle('active', isMenuOpen);
        
        // Prevent body scroll when menu is open
        document.body.style.overflow = isMenuOpen ? 'hidden' : '';
        
        // Update ARIA attributes for accessibility
        mobileMenuBtn.setAttribute('aria-expanded', isMenuOpen);
        navbarNav.setAttribute('aria-hidden', !isMenuOpen);
    }
    
    // Mobile menu button click
    mobileMenuBtn.addEventListener('click', toggleMobileMenu);
    
    // Close mobile menu when clicking overlay
    mobileOverlay.addEventListener('click', function() {
        if (isMenuOpen) {
            toggleMobileMenu();
        }
    });
    
    // Close mobile menu when clicking on links
    navLinks.forEach(link => {
        link.addEventListener('click', function() {
            if (isMenuOpen) {
                toggleMobileMenu();
            }
        });
    });
    
    // Close mobile menu on escape key
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && isMenuOpen) {
            toggleMobileMenu();
        }
    });
    
    // Handle window resize
    window.addEventListener('resize', function() {
        if (window.innerWidth > 768 && isMenuOpen) {
            toggleMobileMenu();
        }
    });
    
    // Highlight active page with better detection
    const currentPage = window.location.pathname.split('/').pop();
    const currentPageWithoutExt = currentPage.replace('.jsp', '');
    
    navLinks.forEach(link => {
        const linkHref = link.getAttribute('href');
        const linkPage = linkHref ? linkHref.split('/').pop() : '';
        const linkPageWithoutExt = linkPage.replace('.jsp', '');
        
        if (linkHref === currentPage || 
            linkPageWithoutExt === currentPageWithoutExt ||
            (currentPage === '' && linkPage === 'HomePage.jsp')) {
            link.classList.add('active');
        }
    });
    
    // Enhanced ripple effect for touch devices
    function createRipple(e, element) {
        const ripple = document.createElement('span');
        const rect = element.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        const x = e.clientX - rect.left - size / 2;
        const y = e.clientY - rect.top - size / 2;
        
        ripple.style.cssText = `
            position: absolute;
            width: ${size}px;
            height: ${size}px;
            left: ${x}px;
            top: ${y}px;
            border-radius: 50%;
            background: rgba(102, 126, 234, 0.3);
            pointer-events: none;
            transform: scale(0);
            animation: rippleAnimation 0.6s linear;
            z-index: 0;
        `;
        
        element.style.position = 'relative';
        element.appendChild(ripple);
        
        setTimeout(() => {
            ripple.remove();
        }, 600);
    }
    
    // Add ripple effect to navigation links
    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            createRipple(e, this);
        });
    });
    
    // Touch gesture support for mobile menu
    let startY = 0;
    let currentY = 0;
    let isDragging = false;
    
    navbarNav.addEventListener('touchstart', function(e) {
        startY = e.touches[0].clientY;
        isDragging = true;
    }, { passive: true });
    
    navbarNav.addEventListener('touchmove', function(e) {
        if (!isDragging || !isMenuOpen) return;
        
        currentY = e.touches[0].clientY;
        const deltaY = currentY - startY;
        
        // Close menu if swiped up significantly
        if (deltaY < -100) {
            toggleMobileMenu();
            isDragging = false;
        }
    }, { passive: true });
    
    navbarNav.addEventListener('touchend', function() {
        isDragging = false;
    });
    
    // Smooth scrolling for anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                const headerOffset = navbar.offsetHeight + 20;
                const elementPosition = target.getBoundingClientRect().top;
                const offsetPosition = elementPosition + window.pageYOffset - headerOffset;
                
                window.scrollTo({
                    top: offsetPosition,
                    behavior: 'smooth'
                });
            }
        });
    });
    
    // Initialize ARIA attributes
    mobileMenuBtn.setAttribute('aria-expanded', 'false');
    mobileMenuBtn.setAttribute('aria-controls', 'navbarNav');
    mobileMenuBtn.setAttribute('aria-label', 'Toggle navigation menu');
    navbarNav.setAttribute('aria-hidden', 'true');
    
    // Add loading animation for navigation items
    const navItems = document.querySelectorAll('.nav-item');
    navItems.forEach((item, index) => {
        item.style.opacity = '0';
        item.style.transform = 'translateY(-10px)';
        
        setTimeout(() => {
            item.style.transition = 'all 0.5s ease';
            item.style.opacity = '1';
            item.style.transform = 'translateY(0)';
        }, 100 * (index + 1));
    });
});

// Enhanced logout function with proper servlet call
function logout() {
    const confirmation = confirm('Are you sure you want to logout?');
    if (confirmation) {
        // Show loading state
        const logoutLink = event.target.closest('.nav-link');
        const originalText = logoutLink.innerHTML;
        logoutLink.innerHTML = '<i class="fas fa-spinner fa-spin"></i> <span>Logging out...</span>';
        
        // Call the logout servlet
        window.location.href = 'logout';
    }
}

// Add performance monitoring
if ('PerformanceObserver' in window) {
    const observer = new PerformanceObserver((list) => {
        for (const entry of list.getEntries()) {
            if (entry.entryType === 'navigation') {
                console.log('Navigation performance:', entry.duration + 'ms');
            }
        }
    });
    observer.observe({ entryTypes: ['navigation'] });
}
</script>

<style>
/* Ripple effect styles */
.ripple-effect {
    position: absolute;
    border-radius: 50%;
    background: rgba(102, 126, 234, 0.3);
    pointer-events: none;
    transform: scale(0);
    animation: rippleAnimation 0.6s linear;
}

@keyframes rippleAnimation {
    to {
        transform: scale(2);
        opacity: 0;
    }
}
</style>

</body>
</html>