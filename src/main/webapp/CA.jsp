<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=5.0">
<title>Join TouristDestination - Premium Signup</title>
<link rel="stylesheet" href="css/responsive-framework.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: var(--space-md);
    position: relative;
    overflow-x: hidden;
}

body::before {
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

.signup-container {
    width: 100%;
    max-width: 500px;
    background: rgba(255, 255, 255, 0.95);
    backdrop-filter: blur(20px);
    padding: var(--space-xl);
    border-radius: var(--radius-2xl);
    box-shadow: var(--shadow-2xl);
    border: 1px solid rgba(255, 255, 255, 0.2);
    position: relative;
    z-index: 10;
    animation: fadeInUp 0.8s ease-out;
}

.signup-header {
    text-align: center;
    margin-bottom: var(--space-xl);
}

.travel-badge {
    width: 70px;
    height: 70px;
    margin: 0 auto var(--space-md);
    background: linear-gradient(135deg, var(--color-primary), var(--color-secondary));
    border-radius: var(--radius-xl);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 2rem;
    color: white;
    box-shadow: var(--shadow-lg);
}

.signup-header h2 {
    font-size: var(--font-size-xxl);
    font-weight: 700;
    color: var(--color-text);
    margin-bottom: var(--space-sm);
}

.signup-subtitle {
    color: var(--color-text-light);
    font-size: var(--font-size-base);
}

.form-group {
    margin-bottom: var(--space-md);
    position: relative;
}

.input-wrapper {
    position: relative;
    display: flex;
    align-items: center;
}

.form-control {
    width: 100%;
    padding: var(--space-sm) var(--space-md) var(--space-sm) 3rem;
    background: rgba(248, 250, 252, 0.8);
    border: 2px solid var(--color-border);
    border-radius: var(--radius-lg);
    color: var(--color-text);
    font-size: var(--font-size-base);
    font-family: 'Poppins', sans-serif;
    transition: all var(--transition-base);
    backdrop-filter: blur(10px);
    min-height: 44px;
}

.form-control:focus {
    outline: none;
    border-color: var(--color-primary);
    background: rgba(255, 255, 255, 0.9);
    box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.input-icon {
    position: absolute;
    left: var(--space-md);
    color: var(--color-text-light);
    font-size: 1.1rem;
    pointer-events: none;
    z-index: 2;
}

.form-control:focus + .input-icon {
    color: var(--color-primary);
}

.error-message {
    color: var(--color-error);
    font-size: var(--font-size-sm);
    margin-top: var(--space-xs);
    margin-left: var(--space-sm);
    display: none;
}

.error-message.show {
    display: block;
}

.help-text {
    color: var(--color-text-muted);
    font-size: var(--font-size-xs);
    margin-top: var(--space-xs);
    margin-left: var(--space-sm);
}

.password-toggle {
    position: absolute;
    right: var(--space-md);
    background: none;
    border: none;
    color: var(--color-text-light);
    cursor: pointer;
    padding: var(--space-xs);
    border-radius: var(--radius-sm);
    transition: all var(--transition-base);
    z-index: 2;
}

.password-toggle:hover {
    color: var(--color-primary);
    background: rgba(102, 126, 234, 0.1);
}

.password-strength {
    margin-top: var(--space-sm);
    margin-left: var(--space-sm);
}

.strength-bar {
    width: 100%;
    height: 4px;
    background: var(--color-border);
    border-radius: 2px;
    overflow: hidden;
    margin-bottom: var(--space-xs);
}

.strength-fill {
    height: 100%;
    width: 0%;
    transition: all var(--transition-base);
    border-radius: 2px;
}

.strength-fill.weak { width: 25%; background: var(--color-error); }
.strength-fill.fair { width: 50%; background: var(--color-warning); }
.strength-fill.good { width: 75%; background: var(--color-success); }
.strength-fill.strong { width: 100%; background: #059669; }

.strength-text {
    font-size: var(--font-size-xs);
    color: var(--color-text-muted);
}

.checkbox-container {
    display: flex;
    align-items: flex-start;
    gap: var(--space-sm);
    cursor: pointer;
    padding: var(--space-sm);
    border-radius: var(--radius-md);
    transition: all var(--transition-base);
}

.checkbox-container:hover {
    background: rgba(102, 126, 234, 0.05);
}

.checkbox-container input[type="checkbox"] {
    display: none;
}

.checkmark {
    width: 20px;
    height: 20px;
    border: 2px solid var(--color-border);
    border-radius: var(--radius-sm);
    position: relative;
    transition: all var(--transition-base);
    flex-shrink: 0;
    margin-top: 2px;
}

.checkbox-container input[type="checkbox"]:checked + .checkmark {
    background: var(--color-primary);
    border-color: var(--color-primary);
}

.checkmark::after {
    content: '';
    position: absolute;
    left: 6px;
    top: 2px;
    width: 6px;
    height: 10px;
    border: solid white;
    border-width: 0 2px 2px 0;
    transform: rotate(45deg);
    opacity: 0;
    transition: opacity var(--transition-base);
}

.checkbox-container input[type="checkbox"]:checked + .checkmark::after {
    opacity: 1;
}

.checkbox-text {
    font-size: var(--font-size-sm);
    color: var(--color-text-light);
    line-height: 1.4;
}

.terms-link {
    color: var(--color-primary);
    text-decoration: none;
    font-weight: 500;
}

.terms-link:hover {
    text-decoration: underline;
}

.btn-primary {
    width: 100%;
    padding: var(--space-md);
    background: linear-gradient(135deg, var(--color-primary) 0%, var(--color-secondary) 100%);
    color: white;
    border: none;
    border-radius: var(--radius-lg);
    font-size: var(--font-size-lg);
    font-weight: 600;
    cursor: pointer;
    transition: all var(--transition-base);
    position: relative;
    overflow: hidden;
    box-shadow: var(--shadow-lg);
    min-height: 44px;
}

.btn-primary:hover:not(:disabled) {
    transform: translateY(-2px);
    box-shadow: var(--shadow-xl);
}

.btn-primary:disabled {
    opacity: 0.7;
    cursor: not-allowed;
    transform: none;
}

.loading-spinner {
    display: none;
    margin-left: var(--space-sm);
}

.login-links {
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
    align-items: center;
    margin-top: var(--space-lg);
}

.login-link, .home-link {
    color: var(--color-primary);
    text-decoration: none;
    font-size: var(--font-size-sm);
    transition: all var(--transition-base);
    padding: var(--space-xs) var(--space-sm);
    border-radius: var(--radius-sm);
}

.login-link:hover, .home-link:hover {
    background: rgba(102, 126, 234, 0.05);
    text-decoration: underline;
}

.home-link {
    color: var(--color-text-muted);
}

.form-control.valid {
    border-color: var(--color-success) !important;
    background: rgba(16, 185, 129, 0.05);
}

.form-control.invalid {
    border-color: var(--color-error) !important;
    background: rgba(220, 38, 38, 0.05);
}

.alert {
    padding: var(--space-md);
    border-radius: var(--radius-lg);
    margin-bottom: var(--space-lg);
    display: flex;
    align-items: center;
    gap: var(--space-sm);
}

.alert-error {
    background: rgba(239, 68, 68, 0.1);
    border: 2px solid rgba(239, 68, 68, 0.2);
    color: var(--color-error);
}

.alert-success {
    background: rgba(34, 197, 94, 0.1);
    border: 2px solid rgba(34, 197, 94, 0.2);
    color: var(--color-success);
}

@media (max-width: 768px) {
    body {
        padding: var(--space-sm);
        align-items: flex-start;
        padding-top: var(--space-lg);
    }
    
    .signup-container {
        padding: var(--space-lg);
    }
    
    .travel-badge {
        width: 60px;
        height: 60px;
        font-size: 1.5rem;
    }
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
    <div class="signup-container">
        <div class="signup-header">
            <div class="travel-badge">
                <i class="fas fa-map-marked-alt"></i>
            </div>
            <h2>Join Our Journey</h2>
            <p class="signup-subtitle">Create your account and explore the world with us</p>
        </div>
        
        <% 
        String errorMessage = (String) request.getAttribute("errorMessage");
        String successMessage = (String) request.getAttribute("successMessage");
        if (errorMessage != null && !errorMessage.trim().isEmpty()) { 
        %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> <%= errorMessage %>
            </div>
        <% } %>
        
        <% if (successMessage != null && !successMessage.trim().isEmpty()) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> <%= successMessage %>
            </div>
        <% } %>
        
        <form id="signupForm" action="signup" method="post" novalidate>
            <div class="row">
                <div class="col-12 col-md-6">
                    <div class="form-group">
                        <div class="input-wrapper">
                            <input type="text" name="fname" id="fname" class="form-control" placeholder="First Name" required minlength="2" maxlength="50">
                            <i class="fas fa-user input-icon"></i>
                        </div>
                        <div class="error-message" id="fname-error"></div>
                    </div>
                </div>
                
                <div class="col-12 col-md-6">
                    <div class="form-group">
                        <div class="input-wrapper">
                            <input type="text" name="lname" id="lname" class="form-control" placeholder="Last Name" required minlength="2" maxlength="50">
                            <i class="fas fa-user-tag input-icon"></i>
                        </div>
                        <div class="error-message" id="lname-error"></div>
                    </div>
                </div>
            </div>
        
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="tel" name="pno" id="pno" class="form-control" placeholder="Phone Number (e.g., +1234567890)" required pattern="[+]?[0-9]{10,15}">
                    <i class="fas fa-phone input-icon"></i>
                </div>
                <div class="error-message" id="pno-error"></div>
            </div>
            
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="email" name="email" id="email" class="form-control" placeholder="Email Address" required>
                    <i class="fas fa-envelope input-icon"></i>
                </div>
                <div class="error-message" id="email-error"></div>
            </div>
            
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="text" name="username" id="username" class="form-control" placeholder="Username" required minlength="3" maxlength="20" pattern="[a-zA-Z0-9_]+">
                    <i class="fas fa-at input-icon"></i>
                </div>
                <div class="error-message" id="username-error"></div>
                <div class="help-text">Username can only contain letters, numbers, and underscores</div>
            </div>
            
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="password" name="password" id="password" class="form-control" placeholder="Password" required minlength="6">
                    <i class="fas fa-lock input-icon"></i>
                    <button type="button" class="password-toggle" id="passwordToggle">
                        <i class="fas fa-eye"></i>
                    </button>
                </div>
                <div class="error-message" id="password-error"></div>
                <div class="password-strength" id="passwordStrength">
                    <div class="strength-bar">
                        <div class="strength-fill"></div>
                    </div>
                    <div class="strength-text">Password strength: <span id="strengthText">Weak</span></div>
                </div>
            </div>
            
            <div class="form-group">
                <div class="input-wrapper">
                    <input type="password" name="confirmPassword" id="confirmPassword" class="form-control" placeholder="Confirm Password" required>
                    <i class="fas fa-lock input-icon"></i>
                </div>
                <div class="error-message" id="confirmPassword-error"></div>
            </div>
            
            <div class="form-group">
                <label class="checkbox-container">
                    <input type="checkbox" name="terms" id="terms" required>
                    <span class="checkmark"></span>
                    <span class="checkbox-text">I agree to the <a href="#" class="terms-link">Terms of Service</a> and <a href="#" class="terms-link">Privacy Policy</a></span>
                </label>
                <div class="error-message" id="terms-error"></div>
            </div>
            
            <div class="form-group">
                <button type="submit" class="btn btn-primary" id="submitBtn">
                    <span class="btn-text">Create Account</span>
                    <i class="fas fa-spinner fa-spin loading-spinner"></i>
                </button>
                
                <div class="login-links">
                    <a href="Login.jsp" class="login-link">Already have an account? Sign in here</a>
                    <a href="HomePage.jsp" class="home-link">← Back to Home</a>
                </div>
            </div>
        </form>
    </div>

    <script>
        // Form validation and enhancement
        class SignupFormValidator {
            constructor() {
                this.form = document.getElementById('signupForm');
                this.submitBtn = document.getElementById('submitBtn');
                this.fields = {
                    fname: document.getElementById('fname'),
                    lname: document.getElementById('lname'),
                    pno: document.getElementById('pno'),
                    email: document.getElementById('email'),
                    username: document.getElementById('username'),
                    password: document.getElementById('password'),
                    confirmPassword: document.getElementById('confirmPassword'),
                    terms: document.getElementById('terms')
                };
                this.init();
            }
            
            init() {
                this.setupEventListeners();
                this.setupPasswordToggle();
                this.checkFormValidity();
            }
            
            setupEventListeners() {
                // Real-time validation
                Object.keys(this.fields).forEach(fieldName => {
                    const field = this.fields[fieldName];
                    if (field) {
                        field.addEventListener('input', () => this.validateField(fieldName));
                        field.addEventListener('blur', () => this.validateField(fieldName));
                        field.addEventListener('focus', () => this.clearError(fieldName));
                    }
                });
                
                // Password strength checking
                this.fields.password.addEventListener('input', () => this.checkPasswordStrength());
                
                // Form submission
                this.form.addEventListener('submit', (e) => this.handleSubmit(e));
                
                // Terms checkbox
                this.fields.terms.addEventListener('change', () => this.checkFormValidity());
            }
            
            setupPasswordToggle() {
                const passwordToggle = document.getElementById('passwordToggle');
                passwordToggle.addEventListener('click', () => {
                    const passwordField = this.fields.password;
                    const icon = passwordToggle.querySelector('i');
                    
                    if (passwordField.type === 'password') {
                        passwordField.type = 'text';
                        icon.classList.remove('fa-eye');
                        icon.classList.add('fa-eye-slash');
                    } else {
                        passwordField.type = 'password';
                        icon.classList.remove('fa-eye-slash');
                        icon.classList.add('fa-eye');
                    }
                });
            }
            
            validateField(fieldName) {
                const field = this.fields[fieldName];
                const value = field.value.trim();
                let isValid = true;
                let errorMessage = '';
                
                switch (fieldName) {
                    case 'fname':
                    case 'lname':
                        if (!value) {
                            isValid = false;
                            errorMessage = (fieldName === 'fname' ? 'First' : 'Last') + ' name is required';
                        } else if (value.length < 2) {
                            isValid = false;
                            errorMessage = (fieldName === 'fname' ? 'First' : 'Last') + ' name must be at least 2 characters';
                        } else if (!/^[a-zA-Z\s]+$/.test(value)) {
                            isValid = false;
                            errorMessage = 'Name can only contain letters and spaces';
                        }
                        break;
                        
                    case 'pno':
                        if (!value) {
                            isValid = false;
                            errorMessage = 'Phone number is required';
                        } else if (!/^[+]?[0-9]{10,15}$/.test(value.replace(/\s/g, ''))) {
                            isValid = false;
                            errorMessage = 'Please enter a valid phone number (10-15 digits)';
                        }
                        break;
                        
                    case 'email':
                        if (!value) {
                            isValid = false;
                            errorMessage = 'Email is required';
                        } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value)) {
                            isValid = false;
                            errorMessage = 'Please enter a valid email address';
                        }
                        break;
                        
                    case 'username':
                        if (!value) {
                            isValid = false;
                            errorMessage = 'Username is required';
                        } else if (value.length < 3) {
                            isValid = false;
                            errorMessage = 'Username must be at least 3 characters';
                        } else if (!/^[a-zA-Z0-9_]+$/.test(value)) {
                            isValid = false;
                            errorMessage = 'Username can only contain letters, numbers, and underscores';
                        }
                        break;
                        
                    case 'password':
                        if (!value) {
                            isValid = false;
                            errorMessage = 'Password is required';
                        } else if (value.length < 6) {
                            isValid = false;
                            errorMessage = 'Password must be at least 6 characters';
                        }
                        // Also validate confirm password if it has a value
                        if (this.fields.confirmPassword.value) {
                            this.validateField('confirmPassword');
                        }
                        break;
                        
                    case 'confirmPassword':
                        if (!value) {
                            isValid = false;
                            errorMessage = 'Please confirm your password';
                        } else if (value !== this.fields.password.value) {
                            isValid = false;
                            errorMessage = 'Passwords do not match';
                        }
                        break;
                }
                
                this.showFieldValidation(fieldName, isValid, errorMessage);
                this.checkFormValidity();
                return isValid;
            }
            
            showFieldValidation(fieldName, isValid, errorMessage) {
                const field = this.fields[fieldName];
                const errorElement = document.getElementById(fieldName + '-error');
                
                if (isValid) {
                    field.classList.remove('invalid');
                    field.classList.add('valid');
                    if (errorElement) {
                        errorElement.classList.remove('show');
                    }
                } else {
                    field.classList.remove('valid');
                    field.classList.add('invalid');
                    if (errorElement) {
                        errorElement.textContent = errorMessage;
                        errorElement.classList.add('show');
                    }
                }
            }
            
            clearError(fieldName) {
                const errorElement = document.getElementById(fieldName + '-error');
                if (errorElement) {
                    errorElement.classList.remove('show');
                }
            }
            
            checkPasswordStrength() {
                const password = this.fields.password.value;
                const strengthFill = document.querySelector('.strength-fill');
                const strengthText = document.getElementById('strengthText');
                
                let strength = 0;
                let strengthLabel = 'Weak';
                
                if (password.length >= 6) strength++;
                if (password.match(/[a-z]/)) strength++;
                if (password.match(/[A-Z]/)) strength++;
                if (password.match(/[0-9]/)) strength++;
                if (password.match(/[^a-zA-Z0-9]/)) strength++;
                
                strengthFill.className = 'strength-fill';
                
                if (strength <= 2) {
                    strengthFill.classList.add('weak');
                    strengthLabel = 'Weak';
                } else if (strength === 3) {
                    strengthFill.classList.add('fair');
                    strengthLabel = 'Fair';
                } else if (strength === 4) {
                    strengthFill.classList.add('good');
                    strengthLabel = 'Good';
                } else {
                    strengthFill.classList.add('strong');
                    strengthLabel = 'Strong';
                }
                
                strengthText.textContent = strengthLabel;
            }
            
            checkFormValidity() {
                let isFormValid = true;
                
                // Check all required fields
                Object.keys(this.fields).forEach(fieldName => {
                    if (fieldName !== 'terms') {
                        const field = this.fields[fieldName];
                        if (!field.value.trim() || field.classList.contains('invalid')) {
                            isFormValid = false;
                        }
                    }
                });
                
                // Check terms checkbox
                if (!this.fields.terms.checked) {
                    isFormValid = false;
                }
                
                this.submitBtn.disabled = !isFormValid;
            }
            
            handleSubmit(e) {
                e.preventDefault();
                
                // Validate all fields
                let isFormValid = true;
                Object.keys(this.fields).forEach(fieldName => {
                    if (fieldName !== 'terms') {
                        if (!this.validateField(fieldName)) {
                            isFormValid = false;
                        }
                    }
                });
                
                // Check terms
                if (!this.fields.terms.checked) {
                    this.showFieldValidation('terms', false, 'You must agree to the terms and conditions');
                    isFormValid = false;
                }
                
                if (isFormValid) {
                    this.showLoadingState();
                    // Submit the form
                    this.form.submit();
                }
            }
            
            showLoadingState() {
                const btnText = this.submitBtn.querySelector('.btn-text');
                const spinner = this.submitBtn.querySelector('.loading-spinner');
                
                this.submitBtn.disabled = true;
                btnText.style.opacity = '0';
                spinner.style.display = 'inline-block';
            }
        }

        // Initialize the form validator when the page loads
        document.addEventListener('DOMContentLoaded', () => {
            new SignupFormValidator();
        });
    </script>

    <!-- Include Footer -->
    <jsp:include page="Footer.jsp" />
</body>
</html>