-- ============================================================
-- MediPortal Enhancement SQL Script
-- Run this in your MySQL (hospital database)
-- ============================================================

CREATE DATABASE IF NOT EXISTS hospital;
USE hospital;

CREATE TABLE IF NOT EXISTS user_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS doctor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    specialist VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS appointment (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userId INT NOT NULL,
    fullName VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    doctor VARCHAR(255) NOT NULL,
    appointmentDate VARCHAR(50) NOT NULL,
    timeSlot VARCHAR(50) DEFAULT NULL,
    symptoms VARCHAR(500),
    status VARCHAR(100) DEFAULT 'Pending',
    FOREIGN KEY (userId) REFERENCES user_details(id)
);

-- Feature 1: Time Slot Booking
ALTER TABLE appointment ADD COLUMN timeSlot VARCHAR(20) DEFAULT NULL;

-- Feature 3: Doctor Ratings & Reviews
CREATE TABLE IF NOT EXISTS doctor_review (
    id INT AUTO_INCREMENT PRIMARY KEY,
    doctorId INT NOT NULL,
    userId INT NOT NULL,
    appointmentId INT NOT NULL,
    rating INT NOT NULL,
    reviewText VARCHAR(500),
    createdAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(appointmentId)
);
