-- Tracking Service Database
CREATE DATABASE IF NOT EXISTS tracking_db;
USE tracking_db;

CREATE TABLE IF NOT EXISTS tracking_updates (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    tracking_id VARCHAR(20) NOT NULL,
    status ENUM('BOOKED', 'PAYMENT_CONFIRMED', 'PICKED_UP', 'AT_WAREHOUSE', 'IN_TRANSIT', 'ARRIVED_AT_HUB', 'OUT_FOR_DELIVERY', 'DELIVERED', 'FAILED_DELIVERY', 'RETURNED') NOT NULL,
    location VARCHAR(255) NOT NULL,
    latitude DECIMAL(10,8),
    longitude DECIMAL(11,8),
    description TEXT,
    updated_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    remarks TEXT,
    INDEX idx_tracking_id (tracking_id),
    INDEX idx_status (status),
    INDEX idx_timestamp (timestamp)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS live_tracking (
    tracking_id VARCHAR(20) PRIMARY KEY,
    current_latitude DECIMAL(10,8),
    current_longitude DECIMAL(11,8),
    agent_id BIGINT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    estimated_delivery_time TIMESTAMP NULL,
    INDEX idx_agent_id (agent_id),
    INDEX idx_last_updated (last_updated)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
