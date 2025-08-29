<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
<title>Join TouristDestination - Premium Signup</title>
<link rel="stylesheet" href="css/responsive-framework.css">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 1rem;
}

.signup-container {
    width: 100%;
    max-width: 480px;
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    padding: 2rem;
    border-radius: 20px;
    box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15);
}

.form-group {
    margin-bottom: 1rem;
}

.form-control {
    width: 100%;
    padding: 0.75rem;
    border: 2px solid #e2e8f0;
    border-radius: 8px;
    font-size: 1rem;
}

.btn {
    width: 100%;
    padding: 0.75rem;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 1rem;
    cursor: pointer;
}

.btn:disabled {
    opacity: 0.7;
    cursor: not-allowed;
}
</style>
</head>
<body>
    <div class="signup-container">
        <h2>Create Account</h2>
        <p>Join us and start your amazing journey</p>
        
        <form id="signupForm" action="signup" method="post">
            <div class="form-group">
                <input type="text" name="fname" id="fname" class="form-control" placeholder="First Name" required>
            </div>
            
            <div class="form-group">
                <input type="text" name="lname" id="lname" class="form-control" placeholder="Last Name" required>
            </div>
            
            <div class="form-group">
                <input type="tel" name="pno" id="pno" class="form-control" placeholder="Phone Number" required>
            </div>
            
            <div class="form-group">
                <input type="email" name="email" id="email" class="form-control" placeholder="Email Address" required>
            </div>
            
            <div class="form-group">
                <input type="text" name="username" id="username" class="form-control" placeholder="Username" required>
            </div>
            
            <div class="form-group">
                <input type="password" name="password" id="password" class="form-control" placeholder="Password" required>
            </div>
            
            <div class="form-group">
                <input type="password" name="confirmPassword" id="confirmPassword" class="form-control" placeholder="Confirm Password" required>
            </div>
            
            <div class="form-group">
                <label>
                    <input type="checkbox" name="terms" id="terms" required>
                    I agree to the Terms of Service and Privacy Policy
                </label>
            </div>
            
            <button type="submit" class="btn" id="submitBtn">Create Account</button>
            
            <div style="text-align: center; margin-top: 1rem;">
                <a href="Login.jsp">Already have an account? Sign in here</a><br>
                <a href="HomePage.jsp">← Back to Home</a>
            </div>
        </form>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.getElementById('signupForm');
            const submitBtn = document.getElementById('submitBtn');
            const inputs = form.querySelectorAll('input[required]');
            
            function checkFormValidity() {
                let isValid = true;
                inputs.forEach(input => {
                    if (!input.value.trim()) {
                        isValid = false;
                    }
                });
                
                const terms = document.getElementById('terms');
                if (!terms.checked) {
                    isValid = false;
                }
                
                submitBtn.disabled = !isValid;
            }
            
            inputs.forEach(input => {
                input.addEventListener('input', checkFormValidity);
                input.addEventListener('change', checkFormValidity);
            });
            
            checkFormValidity();
        });
    </script>
</body>
</html>