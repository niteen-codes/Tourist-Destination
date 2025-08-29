package TouristDestination.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Filter to redirect HTTP requests to HTTPS in production
 */
public class HttpsRedirectFilter implements Filter {
    
    private boolean httpsRequired = false;
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        String env = System.getenv("APP_ENV");
        httpsRequired = "production".equals(env) || "prod".equals(env);
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        
        // Skip HTTPS redirect for health checks and local development
        String requestURI = httpRequest.getRequestURI();
        if (requestURI.contains("/health") || !httpsRequired) {
            chain.doFilter(request, response);
            return;
        }
        
        // Check if request is secure
        boolean isSecure = httpRequest.isSecure() || 
                          "https".equals(httpRequest.getHeader("X-Forwarded-Proto"));
        
        if (!isSecure) {
            String redirectURL = "https://" + httpRequest.getServerName() + httpRequest.getRequestURI();
            if (httpRequest.getQueryString() != null) {
                redirectURL += "?" + httpRequest.getQueryString();
            }
            httpResponse.sendRedirect(redirectURL);
            return;
        }
        
        // Add security headers
        httpResponse.setHeader("Strict-Transport-Security", "max-age=31536000; includeSubDomains");
        httpResponse.setHeader("X-Content-Type-Options", "nosniff");
        httpResponse.setHeader("X-Frame-Options", "SAMEORIGIN");
        httpResponse.setHeader("X-XSS-Protection", "1; mode=block");
        
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // Cleanup if needed
    }
}