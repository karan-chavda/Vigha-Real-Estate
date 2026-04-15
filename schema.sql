-- ============================================================
-- VIGHA REAL ESTATE PLATFORM - DATABASE SCHEMA (v2.0)
-- Compatible with MySQL 8.x
-- ============================================================

CREATE DATABASE IF NOT EXISTS vigha_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE vigha_db;

-- ============================================================
-- CORE REFERENCE TABLES
-- ============================================================

CREATE TABLE roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(30) NOT NULL UNIQUE,
    description VARCHAR(100)
);

INSERT INTO roles (role_name, description) VALUES
('USER', 'Regular buyer user'),
('BROKER', 'Real estate broker/seller'),
('ADMIN', 'System administrator');

CREATE TABLE land_types (
    land_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO land_types (type_name) VALUES
('Agricultural'), ('Residential'), ('Commercial'), ('Industrial');

CREATE TABLE features (
    feature_id INT AUTO_INCREMENT PRIMARY KEY,
    feature_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO features (feature_name) VALUES
('Electricity'), ('Water Well'), ('Fencing'),
('Canal Water'), ('Highway Access'), ('Farm House'),
('Nearby Highway');

CREATE TABLE area_units (
    unit_id INT AUTO_INCREMENT PRIMARY KEY,
    unit_name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO area_units (unit_name) VALUES
('Acre'), ('Vigha'), ('Guntha');

CREATE TABLE road_types (
    road_type_id INT AUTO_INCREMENT PRIMARY KEY,
    road_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO road_types (road_name) VALUES
('Tar Road (Pakka)'), ('Soil Road (Kachha)');

CREATE TABLE languages (
    lang_id INT AUTO_INCREMENT PRIMARY KEY,
    lang_code VARCHAR(5) NOT NULL UNIQUE,
    lang_name VARCHAR(30) NOT NULL,
    native_name VARCHAR(30) NOT NULL
);

INSERT INTO languages (lang_code, lang_name, native_name) VALUES
('en', 'English', 'English'),
('hi', 'Hindi', 'हिंदी'),
('gu', 'Gujarati', 'ગુજરાતી');

-- ============================================================
-- LOCATION HIERARCHY: state -> district -> taluka -> village
-- ============================================================

CREATE TABLE states (
    state_id INT AUTO_INCREMENT PRIMARY KEY,
    state_name VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO states (state_name) VALUES
('Gujarat'), ('Maharashtra'), ('Rajasthan');

CREATE TABLE districts (
    district_id INT AUTO_INCREMENT PRIMARY KEY,
    district_name VARCHAR(50) NOT NULL,
    state_id INT NOT NULL,
    FOREIGN KEY (state_id) REFERENCES states(state_id)
);

INSERT INTO districts (district_name, state_id) VALUES
('Ahmedabad', 1), ('Surat', 1), ('Vadodara', 1),
('Mumbai', 2), ('Pune', 2), ('Nagpur', 2),
('Jaipur', 3), ('Udaipur', 3), ('Jodhpur', 3);

CREATE TABLE talukas (
    taluka_id INT AUTO_INCREMENT PRIMARY KEY,
    taluka_name VARCHAR(50) NOT NULL,
    district_id INT NOT NULL,
    FOREIGN KEY (district_id) REFERENCES districts(district_id)
);

INSERT INTO talukas (taluka_name, district_id) VALUES
('Daskroi', 1), ('Sanand', 1), ('Dholka', 1),
('Olpad', 2), ('Choryasi', 2), ('Kamrej', 2),
('Padra', 3), ('Savli', 3), ('Waghodia', 3);

CREATE TABLE villages (
    village_id INT AUTO_INCREMENT PRIMARY KEY,
    village_name VARCHAR(50) NOT NULL,
    taluka_id INT NOT NULL,
    FOREIGN KEY (taluka_id) REFERENCES talukas(taluka_id)
);

INSERT INTO villages (village_name, taluka_id) VALUES
('Bopal', 1), ('Shela', 1), ('Ghuma', 1),
('Sanand Town', 2), ('Nal', 2), ('Koth', 2),
('Dholka Town', 3), ('Bavla', 3), ('Ranpur', 3);

-- ============================================================
-- USER & BROKER TABLES
-- ============================================================

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    mobile VARCHAR(15),
    password VARCHAR(255) NOT NULL,
    role_id INT NOT NULL DEFAULT 1,
    preferred_lang VARCHAR(5) DEFAULT 'en',
    status VARCHAR(20) DEFAULT 'ACTIVE',
    aadhaar_last4 VARCHAR(4),
    profile_image VARCHAR(255),
    last_login_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
);

CREATE TABLE brokers (
    broker_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL UNIQUE,
    agency_name VARCHAR(100) NOT NULL,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Seed users (passwords are SHA-256 hashed)
-- admin123 => 240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9
-- user123  => 96cae35ce8a9b0244178bf28e4966c2ce1b8385723a96a6b838858cdd6ca0a1e
-- broker123 => 7c0c5a802b6b5b1e1e8e0e3d3e3f3c3b3a3938373635343332313029282726
INSERT INTO users (first_name, last_name, email, mobile, password, role_id, status) VALUES
('Admin', 'Vigha', 'admin@vigha.com', '9999999999', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 3, 'ACTIVE'),
('Krish', 'Patel', 'krishpatel2446250@gmail.com', '9328630699', '96cae35ce8a9b0244178bf28e4966c2ce1b8385723a96a6b838858cdd6ca0a1e', 1, 'ACTIVE'),
('Rajesh', 'Kumar', 'rajesh.kumar@vigha.edu', '9876543210', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 2, 'ACTIVE');

INSERT INTO brokers (user_id, agency_name, is_verified) VALUES
(3, 'Kumar Realty', TRUE);

-- ============================================================
-- USER SESSIONS (Login tracking)
-- ============================================================

CREATE TABLE user_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    session_token VARCHAR(100),
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    login_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    logout_at TIMESTAMP NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- ============================================================
-- ACTIVITY LOG (Audit trail)
-- ============================================================

CREATE TABLE activity_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action VARCHAR(50) NOT NULL,
    entity_type VARCHAR(30),
    entity_id INT,
    description VARCHAR(500),
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE INDEX idx_activity_user ON activity_log(user_id);
CREATE INDEX idx_activity_action ON activity_log(action);
CREATE INDEX idx_activity_date ON activity_log(created_at);

-- ============================================================
-- SELL PROPERTY TABLES (Property Listing)
-- ============================================================

CREATE TABLE properties (
    property_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    land_type_id INT NOT NULL,
    property_name VARCHAR(100) NOT NULL,
    survey_number VARCHAR(50),
    description TEXT,
    -- Location (Step 2)
    state_id INT,
    district_id INT,
    taluka_id INT,
    village_id INT,
    -- Analytics
    view_count INT DEFAULT 0,
    -- Status
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (land_type_id) REFERENCES land_types(land_type_id),
    FOREIGN KEY (state_id) REFERENCES states(state_id),
    FOREIGN KEY (district_id) REFERENCES districts(district_id),
    FOREIGN KEY (taluka_id) REFERENCES talukas(taluka_id),
    FOREIGN KEY (village_id) REFERENCES villages(village_id)
);

-- Step 3: Area & Pricing per unit
CREATE TABLE property_areas (
    area_id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT NOT NULL,
    unit_id INT NOT NULL,
    area_value DECIMAL(10,2) DEFAULT 0,
    price_per_unit DECIMAL(15,2) DEFAULT 0,
    total_price DECIMAL(15,2) DEFAULT 0,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
    FOREIGN KEY (unit_id) REFERENCES area_units(unit_id)
);

-- Step 4: Features
CREATE TABLE property_features (
    property_id INT NOT NULL,
    feature_id INT NOT NULL,
    PRIMARY KEY (property_id, feature_id),
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
    FOREIGN KEY (feature_id) REFERENCES features(feature_id)
);

-- Step 4: Photos
CREATE TABLE property_images (
    image_id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT NOT NULL,
    image_path VARCHAR(255) NOT NULL,
    is_primary BOOLEAN DEFAULT FALSE,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE
);

-- ============================================================
-- PROPERTY DOCUMENTS (with access control)
-- ============================================================

CREATE TABLE property_documents (
    document_id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT NOT NULL,
    uploaded_by INT NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path VARCHAR(500) NOT NULL,
    file_type VARCHAR(50),
    file_size BIGINT DEFAULT 0,
    access_level VARCHAR(20) DEFAULT 'PRIVATE',
    description VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
    FOREIGN KEY (uploaded_by) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE document_access (
    access_id INT AUTO_INCREMENT PRIMARY KEY,
    document_id INT NOT NULL,
    user_id INT NOT NULL,
    granted_by INT NOT NULL,
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (document_id) REFERENCES property_documents(document_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (granted_by) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY uq_doc_user (document_id, user_id)
);

-- ============================================================
-- BUY REQUIREMENT TABLES (Buy Request)
-- ============================================================

CREATE TABLE buy_requirements (
    requirement_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    land_type_id INT,
    preferred_name VARCHAR(100),
    target_zone VARCHAR(100),
    additional_requirements TEXT,
    state_id INT,
    district_id INT,
    taluka_id INT,
    village_id INT,
    area_unit_id INT,
    min_area DECIMAL(10,2),
    max_area DECIMAL(10,2),
    min_budget DECIMAL(15,2),
    max_budget DECIMAL(15,2),
    road_type_id INT,
    notes_for_broker TEXT,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (land_type_id) REFERENCES land_types(land_type_id),
    FOREIGN KEY (state_id) REFERENCES states(state_id),
    FOREIGN KEY (district_id) REFERENCES districts(district_id),
    FOREIGN KEY (taluka_id) REFERENCES talukas(taluka_id),
    FOREIGN KEY (village_id) REFERENCES villages(village_id),
    FOREIGN KEY (area_unit_id) REFERENCES area_units(unit_id),
    FOREIGN KEY (road_type_id) REFERENCES road_types(road_type_id)
);

CREATE TABLE buy_requirement_features (
    requirement_id INT NOT NULL,
    feature_id INT NOT NULL,
    PRIMARY KEY (requirement_id, feature_id),
    FOREIGN KEY (requirement_id) REFERENCES buy_requirements(requirement_id) ON DELETE CASCADE,
    FOREIGN KEY (feature_id) REFERENCES features(feature_id)
);

-- ============================================================
-- MATCHES TABLE (Enhanced)
-- ============================================================

CREATE TABLE matches (
    match_id INT AUTO_INCREMENT PRIMARY KEY,
    requirement_id INT NOT NULL,
    property_id INT NOT NULL,
    match_score DECIMAL(5,2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'NEW',
    buyer_status VARCHAR(20) DEFAULT 'NEW',
    seller_status VARCHAR(20) DEFAULT 'NEW',
    notified_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (requirement_id) REFERENCES buy_requirements(requirement_id) ON DELETE CASCADE,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
    UNIQUE KEY uq_match (requirement_id, property_id)
);

CREATE INDEX idx_match_buyer ON matches(requirement_id);
CREATE INDEX idx_match_property ON matches(property_id);

-- ============================================================
-- CHAT SYSTEM
-- ============================================================

CREATE TABLE chat_conversations (
    conversation_id INT AUTO_INCREMENT PRIMARY KEY,
    user1_id INT NOT NULL,
    user2_id INT NOT NULL,
    last_message_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user1_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (user2_id) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY uq_conversation (user1_id, user2_id)
);

CREATE TABLE chat_messages (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    conversation_id INT NOT NULL,
    sender_id INT NOT NULL,
    content TEXT NOT NULL,
    message_type VARCHAR(20) DEFAULT 'TEXT',
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (conversation_id) REFERENCES chat_conversations(conversation_id) ON DELETE CASCADE,
    FOREIGN KEY (sender_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_chat_conv ON chat_messages(conversation_id);
CREATE INDEX idx_chat_time ON chat_messages(created_at);

-- ============================================================
-- NOTIFICATIONS
-- ============================================================

CREATE TABLE notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    notif_type VARCHAR(30) NOT NULL,
    title VARCHAR(200) NOT NULL,
    message VARCHAR(500),
    link VARCHAR(300),
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE INDEX idx_notif_user ON notifications(user_id);
CREATE INDEX idx_notif_read ON notifications(is_read);

-- ============================================================
-- FAVORITES / WISHLIST
-- ============================================================

CREATE TABLE favorites (
    favorite_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    property_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
    UNIQUE KEY unique_fav (user_id, property_id)
);

CREATE INDEX idx_fav_user ON favorites(user_id);

-- ============================================================
-- PROPERTY VIEWS (Detailed analytics)
-- ============================================================

CREATE TABLE property_views (
    view_id INT AUTO_INCREMENT PRIMARY KEY,
    property_id INT NOT NULL,
    user_id INT,
    ip_address VARCHAR(45),
    viewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE INDEX idx_pv_prop ON property_views(property_id);
CREATE INDEX idx_pv_user ON property_views(user_id);
