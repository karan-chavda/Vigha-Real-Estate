-- ============================================================
-- VIGHA REAL ESTATE PLATFORM - DATABASE SCHEMA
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

-- Seed admin user (password: admin123)
INSERT INTO users (first_name, last_name, email, mobile, password, role_id, status) VALUES
('Admin', 'Vigha', 'admin@vigha.com', '9999999999', 'admin123', 3, 'ACTIVE'),
('Krish', 'Patel', 'krishpatel2446250@gmail.com', '9328630699', 'user123', 1, 'ACTIVE'),
('Rajesh', 'Kumar', 'rajesh.kumar@vigha.edu', '9876543210', 'broker123', 2, 'ACTIVE');

INSERT INTO brokers (user_id, agency_name, is_verified) VALUES
(3, 'Kumar Realty', TRUE);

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
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE
);

-- ============================================================
-- BUY REQUIREMENT TABLES (Buy Request)
-- ============================================================

CREATE TABLE buy_requirements (
    requirement_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    -- Step 1
    land_type_id INT,
    preferred_name VARCHAR(100),
    target_zone VARCHAR(100),
    additional_requirements TEXT,
    -- Step 2 location
    state_id INT,
    district_id INT,
    taluka_id INT,
    village_id INT,
    -- Step 3 area & budget
    area_unit_id INT,
    min_area DECIMAL(10,2),
    max_area DECIMAL(10,2),
    min_budget DECIMAL(15,2),
    max_budget DECIMAL(15,2),
    -- Step 4 preferences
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
-- MATCHES TABLE
-- ============================================================

CREATE TABLE matches (
    match_id INT AUTO_INCREMENT PRIMARY KEY,
    requirement_id INT NOT NULL,
    property_id INT NOT NULL,
    match_score DECIMAL(5,2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'NEW',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (requirement_id) REFERENCES buy_requirements(requirement_id) ON DELETE CASCADE,
    FOREIGN KEY (property_id) REFERENCES properties(property_id) ON DELETE CASCADE
);
