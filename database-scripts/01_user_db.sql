-- User Service Database
CREATE DATABASE IF NOT EXISTS user_db;
USE user_db;

CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(15),
    role ENUM('CUSTOMER', 'AGENT', 'ADMIN') NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample data
INSERT INTO users (name, email, password, phone_number, role, is_active) VALUES
('Admin User', 'admin@courier.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeseJWLvtFAzjg1B7xo4O', '9876543210', 'ADMIN', TRUE),
('John Doe', 'john@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeseJWLvtFAzjg1B7xo4O', '9876543211', 'CUSTOMER', TRUE),
('Rajesh Kumar', 'rajesh@courier.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeseJWLvtFAzjg1B7xo4O', '9876543212', 'AGENT', TRUE);
