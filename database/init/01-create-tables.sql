-- Tourist Destination Database Initialization Script
-- This script creates the necessary tables for the application

USE tourist;

-- Create signup table for user registration
CREATE TABLE IF NOT EXISTS signup (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fname VARCHAR(100) NOT NULL,
    lname VARCHAR(100) NOT NULL,
    mobile VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    status ENUM('active', 'inactive', 'suspended') DEFAULT 'active',
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_mobile (mobile)
);

-- Create admin table for administrator accounts
CREATE TABLE IF NOT EXISTS adminn (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(150),
    full_name VARCHAR(200),
    role ENUM('super_admin', 'admin', 'moderator') DEFAULT 'admin',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    status ENUM('active', 'inactive') DEFAULT 'active',
    INDEX idx_username (username)
);

-- Create booking table for tourist bookings
CREATE TABLE IF NOT EXISTS booking (
    bookingid BIGINT AUTO_INCREMENT PRIMARY KEY,
    firstname VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    DOJ DATE NOT NULL COMMENT 'Date of Journey',
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    mobile VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL,
    address TEXT NOT NULL,
    country VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    dcountry VARCHAR(100) NOT NULL COMMENT 'Destination Country',
    dstate VARCHAR(100) NOT NULL COMMENT 'Destination State', 
    dcity VARCHAR(100) NOT NULL COMMENT 'Destination City',
    transport ENUM('Ship', 'Airplane', 'Private Jet', 'Bus') NOT NULL,
    accomodation ENUM('Hotel', 'Villa', 'Apartment', 'Hostel') NOT NULL,
    booking_status ENUM('pending', 'confirmed', 'cancelled', 'completed') DEFAULT 'confirmed',
    total_amount DECIMAL(10,2) DEFAULT 0.00,
    payment_status ENUM('pending', 'paid', 'failed', 'refunded') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_mobile (mobile),
    INDEX idx_email (email),
    INDEX idx_booking_status (booking_status),
    INDEX idx_doj (DOJ),
    INDEX idx_destination (dcountry, dstate, dcity)
);

-- Create destinations table for managing tourist destinations
CREATE TABLE IF NOT EXISTS destinations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    country VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    description TEXT,
    attractions TEXT,
    best_time_to_visit VARCHAR(100),
    average_cost DECIMAL(10,2),
    rating DECIMAL(2,1) DEFAULT 0.0,
    image_url VARCHAR(500),
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_location (country, state, city),
    INDEX idx_status (status),
    INDEX idx_rating (rating)
);

-- Create accommodations table for managing accommodation options
CREATE TABLE IF NOT EXISTS accommodations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    type ENUM('Hotel', 'Villa', 'Apartment', 'Hostel') NOT NULL,
    country VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address TEXT,
    description TEXT,
    amenities TEXT,
    price_per_night DECIMAL(10,2) NOT NULL,
    rating DECIMAL(2,1) DEFAULT 0.0,
    contact_phone VARCHAR(20),
    contact_email VARCHAR(150),
    image_url VARCHAR(500),
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_location (country, state, city),
    INDEX idx_type (type),
    INDEX idx_status (status),
    INDEX idx_price (price_per_night)
);

-- Create transportation table for managing transportation options
CREATE TABLE IF NOT EXISTS transportation (
    id INT AUTO_INCREMENT PRIMARY KEY,
    type ENUM('Ship', 'Airplane', 'Private Jet', 'Bus') NOT NULL,
    operator_name VARCHAR(200) NOT NULL,
    route_from VARCHAR(200) NOT NULL,
    route_to VARCHAR(200) NOT NULL,
    departure_time TIME,
    arrival_time TIME,
    duration VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    capacity INT DEFAULT 0,
    amenities TEXT,
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_type (type),
    INDEX idx_route (route_from, route_to),
    INDEX idx_status (status),
    INDEX idx_price (price)
);

-- Create booking_history table for tracking booking changes
CREATE TABLE IF NOT EXISTS booking_history (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_id BIGINT NOT NULL,
    action ENUM('created', 'modified', 'cancelled', 'completed') NOT NULL,
    old_values JSON,
    new_values JSON,
    changed_by VARCHAR(100),
    change_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES booking(bookingid) ON DELETE CASCADE,
    INDEX idx_booking_id (booking_id),
    INDEX idx_action (action),
    INDEX idx_created_at (created_at)
);

-- Create notification_log table for tracking sent notifications
CREATE TABLE IF NOT EXISTS notification_log (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    booking_id BIGINT,
    notification_type ENUM('email', 'sms', 'whatsapp') NOT NULL,
    recipient VARCHAR(200) NOT NULL,
    subject VARCHAR(300),
    message TEXT,
    status ENUM('sent', 'failed', 'pending') NOT NULL,
    error_message TEXT,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES booking(bookingid) ON DELETE SET NULL,
    INDEX idx_booking_id (booking_id),
    INDEX idx_type (notification_type),
    INDEX idx_status (status),
    INDEX idx_sent_at (sent_at)
);

-- Insert default admin user
INSERT IGNORE INTO adminn (username, password, email, full_name, role) 
VALUES ('admin', 'admin123', 'admin@touristdestination.com', 'System Administrator', 'super_admin');

-- Insert sample destinations
INSERT IGNORE INTO destinations (name, country, state, city, description, attractions, best_time_to_visit, average_cost, rating) VALUES
('Sydney Opera House', 'Australia', 'New South Wales', 'Sydney', 'Iconic performing arts venue and architectural marvel', 'Opera House, Harbour Bridge, Royal Botanic Gardens', 'September to November, March to May', 2500.00, 4.8),
('London Eye', 'United Kingdom', 'England', 'London', 'Giant observation wheel offering panoramic city views', 'Big Ben, Tower Bridge, British Museum', 'April to September', 3000.00, 4.6),
('Bali Temples', 'Indonesia', 'Bali', 'Denpasar', 'Spiritual and cultural temple complexes', 'Tanah Lot, Uluwatu, Besakih Temple', 'April to October', 1500.00, 4.7),
('Great Wall', 'China', 'Beijing', 'Beijing', 'Ancient fortification and UNESCO World Heritage Site', 'Forbidden City, Temple of Heaven, Summer Palace', 'September to November, March to May', 2000.00, 4.9),
('Taj Mahal', 'India', 'Uttar Pradesh', 'Agra', 'Magnificent marble mausoleum and symbol of love', 'Red Fort, Fatehpur Sikri, Mehtab Bagh', 'October to March', 800.00, 4.8);

-- Insert sample accommodations
INSERT IGNORE INTO accommodations (name, type, country, state, city, description, price_per_night, rating, contact_phone, contact_email) VALUES
('Sydney Harbor Hotel', 'Hotel', 'Australia', 'New South Wales', 'Sydney', 'Luxury hotel with harbor views', 350.00, 4.5, '+61-2-1234-5678', 'info@sydneyharbor.com'),
('London Boutique Inn', 'Hotel', 'United Kingdom', 'England', 'London', 'Charming boutique hotel in central London', 280.00, 4.3, '+44-20-1234-5678', 'bookings@londonboutique.com'),
('Bali Beach Villa', 'Villa', 'Indonesia', 'Bali', 'Denpasar', 'Oceanfront villa with private pool', 200.00, 4.6, '+62-361-123456', 'stay@balibeach.com'),
('Beijing Palace Hotel', 'Hotel', 'China', 'Beijing', 'Beijing', 'Traditional hotel near major attractions', 180.00, 4.4, '+86-10-1234-5678', 'reservations@beijingpalace.com'),
('Agra Heritage Lodge', 'Hotel', 'India', 'Uttar Pradesh', 'Agra', 'Heritage property with Taj Mahal views', 120.00, 4.2, '+91-562-123456', 'booking@agraheritage.com');

-- Insert sample transportation options
INSERT IGNORE INTO transportation (type, operator_name, route_from, route_to, departure_time, arrival_time, price) VALUES
('Airplane', 'Qantas Airways', 'Mumbai', 'Sydney', '14:30:00', '06:15:00', 800.00),
('Airplane', 'British Airways', 'Delhi', 'London', '02:15:00', '07:45:00', 750.00),
('Airplane', 'Garuda Indonesia', 'Singapore', 'Denpasar', '13:20:00', '16:45:00', 300.00),
('Airplane', 'Air China', 'Shanghai', 'Beijing', '18:30:00', '21:00:00', 200.00),
('Bus', 'Luxury Coaches', 'Delhi', 'Agra', '06:00:00', '09:30:00', 25.00);

COMMIT;