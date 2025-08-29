<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
        <title>Tourist Destination Navigation</title>
        <link rel="stylesheet" href="css/responsive-framework.css">
        <link rel="stylesheet" href="css/premium-style.css">
        <link rel="stylesheet" href="css/animations.css">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link
            href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&family=Inter:wght@400;500;600&display=swap"
            rel="stylesheet">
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
                overflow: visible;
                width: 100%;
            }

            .navbar-brand {
                display: flex;
                align-items: center;
                gap: clamp(0.6rem, 2vw, 0.75rem);
                text-decoration: none;
                transition: all 0.3s ease;
                z-index: 1001;
                min-width: 0; /* Allow brand to shrink */
                flex-shrink: 1;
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
                flex-shrink: 0;
            }

            .brand-text {
                font-size: clamp(1rem, 4vw, 1.75rem);
                font-weight: 700;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
                -webkit-background-clip: text;
                background-clip: text;
                -webkit-text-fill-color: transparent;
                letter-spacing: -0.5px;
                line-height: 1.2;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
                max-width: calc(100vw - 120px);
                flex-shrink: 1;
            }

            @media (max-width: 480px) {
                .brand-text {
                    font-size: 0.9rem;
                    display: block;
                    max-width: calc(100vw - 100px);
                }

                .navbar-container {
                    padding: 0 0.5rem;
                }
            }

            /* Ensure brand text is visible on tablets */
            @media (max-width: 768px) and (min-width: 481px) {
                .brand-text {
                    font-size: 1.1rem;
                    max-width: calc(100vw - 140px);
                }
            }

            .navbar-nav {
                display: flex;
                list-style: none;
                align-items: center;
                gap: clamp(0.3rem, 1vw, 0.5rem);
                margin: 0;
                padding: 0;
                flex-wrap: nowrap;
                min-width: 0; /* Allow nav to shrink */
                flex-shrink: 1;
            }

            .nav-item {
                position: relative;
                flex-shrink: 0;
            }

            .nav-link {
                color: #1e293b;
                text-decoration: none;
                font-weight: 600;
                font-size: clamp(0.9rem, 2vw, 1rem);
                padding: clamp(0.6rem, 2vw, 0.75rem) clamp(1rem, 2.5vw, 1.25rem);
                border-radius: clamp(8px, 2vw, 12px);
                transition: all 0.3s ease;
                position: relative;
                overflow: hidden;
                display: flex;
                align-items: center;
                gap: clamp(0.4rem, 1vw, 0.5rem);
                white-space: nowrap;
                min-height: 44px;
                /* Touch-friendly minimum */
                flex-shrink: 0;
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
                font-size: clamp(0.9rem, 1.8vw, 1rem);
                opacity: 1;
                color: #667eea;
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
                flex-shrink: 0;
            }

            .user-avatar:hover {
                transform: scale(1.1);
                box-shadow: 0 8px 25px rgba(240, 147, 251, 0.3);
            }

            .mobile-menu-btn {
                display: none;
                flex-direction: column;
                gap: 4px;
                background: rgba(102, 126, 234, 0.15);
                border: 2px solid rgba(102, 126, 234, 0.4);
                cursor: pointer;
                padding: 0.5rem;
                z-index: 1001;
                border-radius: 8px;
                transition: all 0.3s ease;
                min-width: 48px;
                min-height: 48px;
                width: 48px;
                height: 48px;
                align-items: center;
                justify-content: center;
                position: relative;
                box-shadow: 0 2px 8px rgba(102, 126, 234, 0.2);
                flex-shrink: 0;
            }

            .mobile-menu-btn:hover {
                background: rgba(102, 126, 234, 0.2);
                border-color: rgba(102, 126, 234, 0.5);
            }

            .mobile-menu-line {
                width: 24px;
                height: 3px;
                background: white;
                border-radius: 2px;
                transition: all 0.3s ease;
                display: block;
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

            /* Tablet Responsive */
            @media (max-width: 1024px) and (min-width: 769px) {
                .navbar-container {
                    padding: 0 1.5rem;
                }

                .nav-link {
                    padding: 0.6rem 0.8rem;
                    font-size: 0.9rem;
                }

                .brand-text {
                    font-size: 1.4rem;
                }

                .navbar-nav {
                    gap: 0.2rem;
                }

                .logout-btn,
                .login-btn,
                .signup-btn {
                    padding: 0.6rem 0.8rem !important;
                    font-size: 0.85rem !important;
                }
            }

            /* Enhanced Mobile Responsive */
            @media (max-width: 768px) {
                .navbar-container {
                    padding: 0 1rem;
                    height: 70px;
                }

                .brand-text {
                    font-size: 1.3rem;
                    max-width: calc(100vw - 120px);
                }

                .brand-icon {
                    width: 38px;
                    height: 38px;
                    font-size: 1.3rem;
                }

                /* Force mobile menu button to be visible */
                .mobile-menu-btn {
                    display: flex !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                    background: #667eea !important;
                    border: none !important;
                    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3) !important;
                    position: relative !important;
                    z-index: 1002 !important;
                    flex-shrink: 0 !important;
                    margin-left: auto !important;
                }

                /* Hide desktop navigation on mobile */
                .navbar-nav {
                    display: none !important;
                    position: fixed;
                    top: 70px;
                    left: 0;
                    right: 0;
                    bottom: 0;
                    background: rgba(255, 255, 255, 0.98);
                    backdrop-filter: blur(20px);
                    flex-direction: column;
                    padding: 2rem 1.5rem;
                    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
                    transform: translateX(-100%);
                    opacity: 0;
                    visibility: hidden;
                    transition: all 0.4s cubic-bezier(0.25, 0.46, 0.45, 0.94);
                    gap: 0.5rem;
                    justify-content: flex-start;
                    align-items: stretch;
                    overflow-y: auto;
                    z-index: 1000;
                }

                /* Show mobile navigation when active */
                .navbar-nav.active {
                    display: flex !important;
                    transform: translateX(0) !important;
                    opacity: 1 !important;
                    visibility: visible !important;
                }

                .navbar-nav.active .nav-item {
                    display: block !important;
                    width: 100% !important;
                }

                .navbar-nav.active .nav-link {
                    display: flex !important;
                    visibility: visible !important;
                }

                .navbar-nav.active .nav-link span {
                    display: inline !important;
                }

                .nav-item {
                    width: 100%;
                }

                .nav-link {
                    padding: 1rem 1.2rem;
                    border-radius: 12px;
                    width: 100%;
                    font-size: 1.1rem;
                    font-weight: 700;
                    justify-content: flex-start;
                    background: rgba(102, 126, 234, 0.08);
                    border: 1px solid rgba(102, 126, 234, 0.2);
                    margin-bottom: 0.5rem;
                    color: #1e293b;
                    display: flex !important;
                    align-items: center;
                    gap: 0.75rem;
                    box-shadow: 0 2px 4px rgba(102, 126, 234, 0.1);
                }

                .nav-link span {
                    font-weight: 700;
                    color: #1e293b;
                    display: inline !important;
                }

                .nav-link:hover {
                    background: rgba(102, 126, 234, 0.12);
                    transform: translateX(5px);
                    box-shadow: 0 4px 8px rgba(102, 126, 234, 0.15);
                }

                .nav-link.active {
                    background: rgba(102, 126, 234, 0.15);
                    border-color: rgba(102, 126, 234, 0.4);
                    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.2);
                }

                /* Mobile menu user section */
                .user-info-item,
                .nav-item:has(.logout-btn),
                .nav-item:has(.login-btn),
                .nav-item:has(.signup-btn) {
                    margin-top: 1rem;
                    padding-top: 1rem;
                    border-top: 2px solid rgba(102, 126, 234, 0.1);
                }

                .user-info-item:first-of-type {
                    border-top: none;
                    margin-top: 1.5rem;
                    padding-top: 1.5rem;
                    border-top: 2px solid rgba(102, 126, 234, 0.1);
                }

                /* Ensure auth buttons are visible and properly styled */
                .login-btn,
                .signup-btn {
                    margin-bottom: 0.5rem !important;
                    padding: 1rem 1.5rem !important;
                    font-size: 1rem !important;
                    border-radius: 12px !important;
                    justify-content: center !important;
                    width: 100% !important;
                    display: flex !important;
                    align-items: center !important;
                    gap: 0.5rem !important;
                }

                .signup-btn {
                    margin-bottom: 1rem !important;
                }
            }

            @media (max-width: 480px) {
                .navbar-container {
                    padding: 0 0.8rem;
                    height: 65px;
                }

                /* Enhanced mobile menu button for small screens */
                .mobile-menu-btn {
                    display: flex !important;
                    padding: 0.3rem;
                    background: #667eea !important;
                    border: none !important;
                    width: 44px !important;
                    height: 44px !important;
                    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3) !important;
                    position: relative !important;
                    z-index: 1002 !important;
                    flex-shrink: 0 !important;
                    margin-left: auto !important;
                    border-radius: 8px !important;
                }

                .mobile-menu-line {
                    width: 22px;
                    background: white !important;
                }

                .navbar-nav {
                    top: 65px;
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

                /* Ensure logout button is visible on small screens */
                .logout-btn {
                    display: flex !important;
                    width: 100% !important;
                    justify-content: center !important;
                }
            }

            /* Desktop auth buttons visibility */
            @media (min-width: 769px) {
                .navbar-nav {
                    display: flex !important;
                    position: static !important;
                    flex-direction: row !important;
                    flex-wrap: nowrap !important;
                    background: transparent !important;
                    box-shadow: none !important;
                    transform: none !important;
                    opacity: 1 !important;
                    visibility: visible !important;
                    padding: 0 !important;
                    overflow: visible !important;
                    width: auto !important;
                    height: auto !important;
                    top: auto !important;
                    left: auto !important;
                    right: auto !important;
                    bottom: auto !important;
                    z-index: auto !important;
                    flex-shrink: 1;
                }

                .login-btn,
                .signup-btn,
                .logout-btn {
                    white-space: nowrap !important;
                    width: auto !important;
                    flex-shrink: 0 !important;
                }

                .user-info-item {
                    flex-shrink: 0 !important;
                }
            }

            /* Ensure navigation text is always visible in mobile menu */
            @media (max-width: 640px) {
                .navbar-nav.active .nav-link span {
                    display: block !important;
                }

                .navbar-nav.active .nav-link {
                    padding: 1rem 1.2rem !important;
                    justify-content: flex-start !important;
                }
            }
            
            /* Fix for smaller desktop screens to prevent login/signup button overflow */
            @media (max-width: 1200px) and (min-width: 769px) {
                .navbar-container {
                    flex-wrap: wrap;
                }
                
                .navbar-nav {
                    gap: 0.25rem !important;
                    flex-wrap: wrap !important; /* Allow items to wrap to the next line */
                    justify-content: flex-end !important; /* Align wrapped items to the right */
                    flex: 1;
                    min-width: 0;
                }

                .nav-link {
                    padding: 0.5rem 0.7rem !important;
                    font-size: 0.85rem !important;
                    min-width: 0;
                    flex-shrink: 1;
                }

                .nav-link span {
                    display: inline !important;
                    overflow: hidden;
                    text-overflow: ellipsis;
                }

                .logout-btn,
                .login-btn,
                .signup-btn {
                    min-width: 80px !important;
                    text-align: center !important;
                    flex-shrink: 0;
                }

                .user-info-display {
                    padding: 0.5rem 0.7rem !important;
                    font-size: 0.8rem !important;
                    flex-shrink: 0;
                }

                .user-avatar {
                    width: 30px !important;
                    height: 30px !important;
                    font-size: 0.7rem !important;
                    flex-shrink: 0;
                }
                
                /* Ensure brand doesn't take too much space */
                .navbar-brand {
                    flex: 0 0 auto;
                    max-width: 30%;
                }
            }

            /* Ensure logout button is always visible on all screen sizes */
            .logout-btn {
                display: flex !important;
                align-items: center !important;
                justify-content: center !important;
                flex-shrink: 0 !important;
                min-width: 90px !important;
            }

            .logout-btn span {
                display: inline !important;
            }

            /* Enhanced Navigation Link Visibility */
            .nav-link span {
                font-weight: 700;
                letter-spacing: 0.5px;
                text-shadow: 0 1px 2px rgba(0, 0, 0, 0.1);
                color: #1e293b;
                flex-shrink: 1;
                min-width: 0;
                overflow: hidden;
                text-overflow: ellipsis;
            }

            .nav-link:hover span {
                color: #667eea;
                font-weight: 800;
                text-shadow: 0 2px 4px rgba(102, 126, 234, 0.2);
            }

            .nav-link.active span {
                color: #667eea;
                font-weight: 800;
                text-shadow: 0 2px 5px rgba(102, 126, 234, 0.4);
            }

            /* Ensure icons are also more visible */
            .nav-link:hover i {
                color: #667eea;
                transform: scale(1.1);
            }

            .nav-link.active i {
                color: #667eea;
                transform: scale(1.1);
            }

            /* User Info Display Styles */
            .user-info-item {
                display: flex;
                align-items: center;
                justify-content: center;
                padding: 0.5rem 0;
                flex-shrink: 0;
            }

            .user-info-display {
                display: flex;
                align-items: center;
                gap: 0.75rem;
                padding: 0.75rem 1rem;
                background: rgba(102, 126, 234, 0.08);
                border-radius: 12px;
                border: 1px solid rgba(102, 126, 234, 0.2);
                flex-shrink: 0;
            }

            .username-display {
                font-weight: 600;
                color: #1e293b;
                font-size: 0.95rem;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
                max-width: 120px;
            }

            /* Enhanced Login/Signup/Logout Button Styles */
            .login-btn {
                background: rgba(102, 126, 234, 0.1) !important;
                border: 1px solid rgba(102, 126, 234, 0.3) !important;
                color: #667eea !important;
                font-weight: 600 !important;
                flex-shrink: 0;
            }

            .login-btn:hover {
                background: rgba(102, 126, 234, 0.15) !important;
                border-color: rgba(102, 126, 234, 0.5) !important;
                transform: translateY(-2px) !important;
            }

            .signup-btn {
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%) !important;
                color: white !important;
                font-weight: 600 !important;
                border: 1px solid transparent !important;
                box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3) !important;
                flex-shrink: 0;
            }

            .signup-btn:hover {
                background: linear-gradient(135deg, #5a6fd8 0%, #6a4190 100%) !important;
                transform: translateY(-2px) !important;
                box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4) !important;
            }

            .signup-btn i {
                color: white !important;
            }

            .logout-btn {
                background: rgba(220, 38, 38, 0.1) !important;
                border: 1px solid rgba(220, 38, 38, 0.3) !important;
                color: #dc2626 !important;
                font-weight: 600 !important;
                flex-shrink: 0;
            }

            .logout-btn:hover {
                background: rgba(220, 38, 38, 0.15) !important;
                border-color: rgba(220, 38, 38, 0.5) !important;
                transform: translateY(-2px) !important;
            }

            .logout-btn i {
                color: #dc2626 !important;
            }

            /* Mobile responsive adjustments for auth buttons and user info */
            @media (max-width: 768px) {

                .login-btn,
                .signup-btn,
                .logout-btn {
                    margin-bottom: 0.5rem;
                    padding: 1rem 1.5rem !important;
                    font-size: 1rem !important;
                    border-radius: 12px !important;
                    justify-content: center !important;
                    width: 100% !important;
                }

                .signup-btn,
                .logout-btn {
                    margin-bottom: 1rem;
                }

                .user-info-item {
                    width: 100%;
                    margin-bottom: 1rem;
                }

                .user-info-display {
                    width: 100%;
                    justify-content: center;
                    padding: 1rem;
                    font-size: 1rem;
                }

                .username-display {
                    font-size: 1rem;
                    font-weight: 700;
                }
            }

            /* Touch and Hover Interactions */
            @media (hover: none) {
                .nav-link:hover {
                    transform: none;
                    background: rgba(102, 126, 234, 0.08);
                }

                .login-btn:hover {
                    transform: none !important;
                    background: rgba(102, 126, 234, 0.15) !important;
                }

                .signup-btn:hover {
                    transform: none !important;
                    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%) !important;
                }

                .logout-btn:hover {
                    transform: none !important;
                    background: rgba(220, 38, 38, 0.15) !important;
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

            /* Ensure minimum touch targets on all devices */
            @media (max-width: 768px) {

                .nav-link,
                .mobile-menu-btn,
                .user-avatar {
                    min-height: 48px;
                    min-width: 48px;
                }

                .mobile-menu-btn {
                    width: 48px;
                    height: 48px;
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
                backdrop-filter: blur(2px);
            }

            .mobile-overlay.active {
                opacity: 1;
                visibility: visible;
            }

            /* Ensure mobile menu is above overlay */
            @media (max-width: 768px) {
                .navbar-nav.active {
                    z-index: 1000 !important;
                }
            }

            /* Force mobile menu visibility when active */
            @media (max-width: 768px) {
                .navbar-nav.active {
                    display: flex !important;
                    position: fixed !important;
                    top: 65px !important;
                    left: 0 !important;
                    right: 0 !important;
                    bottom: 0 !important;
                    background: rgba(255, 255, 255, 0.98) !important;
                    z-index: 1000 !important;
                    transform: translateX(0) !important;
                    opacity: 1 !important;
                    visibility: visible !important;
                    flex-direction: column !important;
                    padding: 2rem 1.5rem !important;
                    gap: 0.5rem !important;
                    justify-content: flex-start !important;
                    align-items: stretch !important;
                    overflow-y: auto !important;
                }

                .navbar-nav.active .nav-item {
                    display: block !important;
                    width: 100% !important;
                    margin-bottom: 0.3rem !important;
                }

                .navbar-nav.active .nav-link {
                    display: flex !important;
                    padding: 1rem 1.2rem !important;
                    background: rgba(102, 126, 234, 0.05) !important;
                    border: 1px solid rgba(102, 126, 234, 0.15) !important;
                    border-radius: 12px !important;
                    color: #1e293b !important;
                    font-size: 1.1rem !important;
                    font-weight: 700 !important;
                    justify-content: flex-start !important;
                    align-items: center !important;
                    gap: 0.5rem !important;
                    width: 100% !important;
                }

                .navbar-nav.active .nav-link span {
                    display: inline !important;
                    color: #1e293b !important;
                    font-weight: 700 !important;
                }

                .navbar-nav.active .nav-link i {
                    display: inline !important;
                    color: #667eea !important;
                }
            }

            /* Animation for page load */
            .navbar-container>* {
                animation: fadeInUp 0.6s ease-out;
            }

            .nav-item:nth-child(1) {
                animation-delay: 0.1s;
            }

            .nav-item:nth-child(2) {
                animation-delay: 0.2s;
            }

            .nav-item:nth-child(3) {
                animation-delay: 0.3s;
            }

            .nav-item:nth-child(4) {
                animation-delay: 0.4s;
            }

            .nav-item:nth-child(5) {
                animation-delay: 0.5s;
            }



            /* CRITICAL: Ensure mobile menu button visibility and functionality */
            @media (max-width: 768px) {
                #mobileMenuBtn {
                    display: flex !important;
                    position: relative !important;
                    z-index: 1001 !important;
                    background: #667eea !important;
                    border: none !important;
                    border-radius: 8px !important;
                    width: 48px !important;
                    height: 48px !important;
                    flex-direction: column !important;
                    align-items: center !important;
                    justify-content: center !important;
                    gap: 4px !important;
                    cursor: pointer !important;
                    visibility: visible !important;
                    opacity: 1 !important;
                    margin-left: auto !important;
                    box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3) !important;
                }

                #mobileMenuBtn .mobile-menu-line {
                    display: block !important;
                    width: 24px !important;
                    height: 3px !important;
                    background: white !important;
                    border-radius: 2px !important;
                }

                /* Hide desktop navigation on mobile */
                .navbar-nav {
                    display: none !important;
                }

                .navbar-nav.active {
                    display: flex !important;
                    position: fixed !important;
                    top: 70px !important;
                    left: 0 !important;
                    right: 0 !important;
                    bottom: 0 !important;
                    background: white !important;
                    z-index: 9998 !important;
                    flex-direction: column !important;
                    padding: 80px 20px 20px 20px !important;
                    gap: 10px !important;
                    justify-content: flex-start !important;
                    align-items: stretch !important;
                    overflow-y: auto !important;
                }

                .navbar-nav.active .nav-item {
                    display: block !important;
                    width: 100% !important;
                }

                .navbar-nav.active .nav-link {
                    display: flex !important;
                    padding: 15px 20px !important;
                    background: #f8f9fa !important;
                    border: 1px solid #e9ecef !important;
                    border-radius: 8px !important;
                    color: #333 !important;
                    font-size: 16px !important;
                    font-weight: 600 !important;
                    text-decoration: none !important;
                    align-items: center !important;
                    gap: 10px !important;
                    margin-bottom: 5px !important;
                }

                .navbar-nav.active .nav-link:hover {
                    background: #667eea !important;
                    color: white !important;
                }

                .navbar-nav.active .nav-link i {
                    color: #667eea !important;
                    font-size: 18px !important;
                }

                .navbar-nav.active .nav-link:hover i {
                    color: white !important;
                }
            }
            
            /* Fix for large screen navigation overflow */
            @media (min-width: 1200px) {
                .navbar-container {
                    flex-wrap: nowrap;
                }
                
                .navbar-nav {
                    flex-wrap: nowrap !important;
                }
            }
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

                    <% String username=(String) session.getAttribute("username"); if (username !=null) { %>
                        <li class="nav-item">
                            <a href="Booking.jsp" class="nav-link">
                                <i class="fas fa-calendar-check"></i>
                                <span>My Bookings</span>
                            </a>
                        </li>
                        <li class="nav-item user-info-item">
                            <div class="user-info-display">
                                <div class="user-avatar" title="Welcome, <%= username %>">
                                    <%= username.substring(0, 1).toUpperCase() %>
                                </div>
                                <span class="username-display">Welcome, <%= username %></span>
                            </div>
                        </li>
                        <li class="nav-item">
                            <a href="#" class="nav-link logout-btn" onclick="logout()">
                                <i class="fas fa-sign-out-alt"></i>
                                <span>Logout</span>
                            </a>
                        </li>
                        <% } else { %>
                            <li class="nav-item">
                                <a href="Login.jsp" class="nav-link login-btn">
                                    <i class="fas fa-sign-in-alt"></i>
                                    <span>Login</span>
                                </a>
                            </li>
                            <li class="nav-item">
                                <a href="CA.jsp" class="nav-link signup-btn">
                                    <i class="fas fa-user-plus"></i>
                                    <span>Sign Up</span>
                                </a>
                            </li>
                            <% } %>
                </ul>
            </div>
        </nav>

        <script>
            // Enhanced Navigation Script with Mobile Optimization
            document.addEventListener('DOMContentLoaded', function () {
                const navbar = document.getElementById('navbar');
                const mobileMenuBtn = document.getElementById('mobileMenuBtn');
                const navbarNav = document.getElementById('navbarNav');
                const navLinks = document.querySelectorAll('.nav-link');
                let isMenuOpen = false;
                // Ensure proper mobile/desktop navigation display
                function ensureMobileMenuVisibility() {
                    if (window.innerWidth <= 768) {
                        if (mobileMenuBtn) {
                            mobileMenuBtn.style.display = 'flex';
                        }
                        // Hide desktop nav on mobile unless active
                        if (navbarNav && !navbarNav.classList.contains('active')) {
                            navbarNav.style.display = 'none';
                        }
                    } else {
                        // Show desktop nav on larger screens
                        if (navbarNav) {
                            navbarNav.style.display = 'flex';
                            navbarNav.classList.remove('active');
                        }
                        if (mobileMenuBtn) {
                            mobileMenuBtn.style.display = 'none';
                        }
                        // Reset body overflow
                        document.body.style.overflow = '';
                        // Remove close button if exists
                        const closeBtn = document.getElementById('mobileCloseBtn');
                        if (closeBtn) {
                            closeBtn.remove();
                        }
                        isMenuOpen = false;
                    }
                }

                // Call on load and resize
                ensureMobileMenuVisibility();
                window.addEventListener('resize', ensureMobileMenuVisibility);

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

                window.addEventListener('scroll', function () {
                    if (!ticking) {
                        requestAnimationFrame(updateNavbar);
                        ticking = true;
                    }
                });
                // Simplified and reliable mobile menu toggle
                function toggleMobileMenu() {
                    isMenuOpen = !isMenuOpen;
                    if (isMenuOpen) {
                        // Open menu
                        navbarNav.classList.add('active');
                        navbarNav.style.display = 'flex';
                        mobileMenuBtn.classList.add('active');
                        mobileOverlay.classList.add('active');
                        document.body.style.overflow = 'hidden';
                        
                        // Animate menu items
                        const navItems = navbarNav.querySelectorAll('.nav-item');
                        navItems.forEach((item, index) => {
                            item.style.opacity = '0';
                            item.style.transform = 'translateX(-20px)';
                            setTimeout(() => {
                                item.style.transition = 'all 0.3s ease';
                                item.style.opacity = '1';
                                item.style.transform = 'translateX(0)';
                            }, index * 50);
                        });
                    } else {
                        // Close menu
                        navbarNav.classList.remove('active');
                        mobileOverlay.classList.remove('active');
                        mobileMenuBtn.classList.remove('active');
                        document.body.style.overflow = '';
                        
                        // Hide menu after animation
                        setTimeout(() => {
                            if (!navbarNav.classList.contains('active')) {
                                navbarNav.style.display = 'none';
                            }
                        }, 400);
                    }

                    // Update ARIA attributes
                    mobileMenuBtn.setAttribute('aria-expanded', isMenuOpen);
                    navbarNav.setAttribute('aria-hidden', !isMenuOpen);
                }

                // Mobile menu button click
                mobileMenuBtn.addEventListener('click', toggleMobileMenu);
                // Close mobile menu when clicking overlay
                mobileOverlay.addEventListener('click', function () {
                    if (isMenuOpen) {
                        toggleMobileMenu();
                    }
                });

                // Close mobile menu when clicking on links
                navLinks.forEach(link => {
                    link.addEventListener('click', function (e) {
                        // Don't close menu immediately for logout link to show loading state
                        if (!this.classList.contains('logout-btn')) {
                            if (isMenuOpen) {
                                setTimeout(() => {
                                    toggleMobileMenu();
                                }, 100);
                            }
                        } else {
                            // For logout, close menu after confirmation
                            if (isMenuOpen) {
                                setTimeout(() => {
                                    toggleMobileMenu();
                                }, 300);
                            }
                        }
                    });
                });
                // Close mobile menu on escape key
                document.addEventListener('keydown', function (e) {
                    if (e.key === 'Escape' && isMenuOpen) {
                        toggleMobileMenu();
                    }
                });
                // Handle window resize
                window.addEventListener('resize', function () {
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
                    link.addEventListener('click', function (e) {
                        createRipple(e, this);
                    });
                });
                // Touch gesture support for mobile menu
                let startY = 0;
                let currentY = 0;
                let isDragging = false;

                navbarNav.addEventListener('touchstart', function (e) {
                    startY = e.touches[0].clientY;
                    isDragging = true;
                }, { passive: true });
                navbarNav.addEventListener('touchmove', function (e) {
                    if (!isDragging || !isMenuOpen) return;

                    currentY = e.touches[0].clientY;
                    const deltaY = currentY - startY;

                    // Close menu if swiped up significantly
                    if (deltaY < -100) {
                        toggleMobileMenu();
                        isDragging = false;
                    }
                }, { passive: true });
                navbarNav.addEventListener('touchend', function () {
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
                    if (logoutLink) {
                        const originalText = logoutLink.innerHTML;
                        logoutLink.innerHTML = '<i class="fas fa-spinner fa-spin"></i> <span>Logging out...</span>';
                        logoutLink.style.pointerEvents = 'none';
                    }

                    // Call the logout servlet
                    setTimeout(() => {
                        window.location.href = 'logout';
                    }, 500);
                }
            }

            // Add performance monitoring
            if ('PerformanceObserver' in window) {
                const observer = new PerformanceObserver((list) => {
                    for (const entry of list.getEntries()) {
                        if (entry.entryType === 'navigation') {
                            // Performance monitoring for navigation timing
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