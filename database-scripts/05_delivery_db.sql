-- Delivery Service Database
CREATE DATABASE IF NOT EXISTS delivery_db;
USE delivery_db;

CREATE TABLE IF NOT EXISTS agents (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNIQUE NOT NULL,
    agent_code VARCHAR(20) UNIQUE NOT NULL,
    vehicle_type ENUM('BIKE', 'VAN', 'TRUCK') NOT NULL,
    vehicle_number VARCHAR(20),
    zone_id BIGINT NOT NULL,
    max_capacity INT DEFAULT 20,
    current_load INT DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    rating DECIMAL(3,2) DEFAULT 0.00,
    total_deliveries INT DEFAULT 0,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_agent_code (agent_code),
    INDEX idx_zone_id (zone_id),
    INDEX idx_is_available (is_available)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS delivery_zones (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    zone_name VARCHAR(100) NOT NULL,
    pincode_range_start VARCHAR(10),
    pincode_range_end VARCHAR(10),
    city VARCHAR(100),
    state VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    INDEX idx_zone_name (zone_name),
    INDEX idx_city (city)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS delivery_assignments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tracking_id VARCHAR(20) UNIQUE NOT NULL,
    agent_id BIGINT NOT NULL,
    zone_id BIGINT NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    pickup_time TIMESTAMP NULL,
    delivery_attempt_count INT DEFAULT 0,
    delivery_status ENUM('ASSIGNED', 'PICKED_UP', 'IN_TRANSIT', 'DELIVERED', 'FAILED', 'RETURNED') NOT NULL,
    delivered_at TIMESTAMP NULL,
    failure_reason TEXT,
    receiver_signature VARCHAR(255),
    proof_of_delivery VARCHAR(255),
    INDEX idx_tracking_id (tracking_id),
    INDEX idx_agent_id (agent_id),
    INDEX idx_zone_id (zone_id),
    INDEX idx_delivery_status (delivery_status),
    FOREIGN KEY (agent_id) REFERENCES agents(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert sample delivery zones
INSERT INTO delivery_zones (zone_name, pincode_range_start, pincode_range_end, city, state, is_active) VALUES
('Delhi North', '110001', '110099', 'New Delhi', 'Delhi', TRUE),
('Delhi South', '110200', '110299', 'New Delhi', 'Delhi', TRUE),
('Mumbai East', '400001', '400099', 'Mumbai', 'Maharashtra', TRUE),
('Mumbai West', '400100', '400199', 'Mumbai', 'Maharashtra', TRUE),
('Bangalore Central', '560001', '560099', 'Bangalore', 'Karnataka', TRUE);
