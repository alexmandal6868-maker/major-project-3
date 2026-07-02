-- Database schema for Nepal Tour and Travel login system
CREATE DATABASE IF NOT EXISTS tour_travel_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tour_travel_db;

CREATE TABLE IF NOT EXISTS users (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('user', 'admin') NOT NULL DEFAULT 'user',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE users
  ADD COLUMN IF NOT EXISTS role ENUM('user', 'admin') NOT NULL DEFAULT 'user' AFTER password;

INSERT INTO users (name, email, password, role)
VALUES (
  'Admin',
  'admin@nepaltravel.com',
  '$2y$10$MLhr3yy5ZXBL3bLwi0yaXOFEvYDdhgMDb73z1yFhPiaeWTPO4KwRe',
  'admin'
)
ON DUPLICATE KEY UPDATE role = 'admin';

CREATE TABLE IF NOT EXISTS service_items (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  service_type ENUM('hotel', 'flight', 'bus', 'rental', 'mall') NOT NULL,
  title VARCHAR(190) NOT NULL,
  location VARCHAR(190) NOT NULL,
  price VARCHAR(80) DEFAULT NULL,
  code VARCHAR(80) DEFAULT NULL,
  operator_name VARCHAR(190) DEFAULT NULL,
  details TEXT DEFAULT NULL,
  amenities TEXT DEFAULT NULL,
  phone VARCHAR(50) DEFAULT NULL,
  image_url VARCHAR(500) DEFAULT NULL,
  status VARCHAR(100) NOT NULL DEFAULT 'Active',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_service_identity (service_type, title, location),
  INDEX idx_service_type (service_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS service_requests (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  user_id INT UNSIGNED NOT NULL,
  service_type ENUM('hotel', 'flight', 'bus', 'rental', 'mall') NOT NULL,
  service_name VARCHAR(190) NOT NULL,
  service_code VARCHAR(80) DEFAULT NULL,
  message TEXT DEFAULT NULL,
  status ENUM('Pending', 'Approved', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Pending',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  INDEX idx_request_user (user_id),
  CONSTRAINT fk_service_requests_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS stories (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(190) NOT NULL,
  body TEXT NOT NULL,
  image_url VARCHAR(500) NOT NULL,
  badge VARCHAR(50) NOT NULL DEFAULT 'Featured',
  story_date DATE NOT NULL,
  display_order INT UNSIGNED NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_story_title_date (title, story_date),
  INDEX idx_story_order (display_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO service_items (service_type, title, location, price, code, operator_name, details, amenities, phone, image_url, status)
VALUES
  ('flight', 'Kathmandu to Pokhara Morning Flight', 'KTM Airport -> PKR Runway', 'Rs. 5,200', 'U4-501', 'Buddha Air', 'Fast mountain-view sector for Pokhara travelers.', 'Window seats, 25 minute sector, checked baggage', '+977-1-5542494', 'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=700&h=420&fit=crop', 'Active Runway Scheduled'),
  ('bus', 'Kathmandu-Pokhara Deluxe', 'Kathmandu to Pokhara', 'Rs. 1,600', 'KTMT-101', 'Greenline Tourist Bus', '7 hrs journey with comfortable tourist seating.', 'AC, reclining seats, charging', '+977-9800000101', 'https://images.unsplash.com/photo-1570125909232-eb263c188f7e?w=700&h=420&fit=crop', 'Active Route Operational'),
  ('rental', 'Royal Enfield Classic 350', 'Pokhara', 'Rs. 3,500 / day', 'RE-350-PKR', 'Pokhara Bike Rental', 'Cruiser bike for lakeside and hill-route rides.', 'Helmet, jacket, route map', '+977-9811110202', 'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?w=700&h=420&fit=crop', 'Available Active Supply')
ON DUPLICATE KEY UPDATE title = VALUES(title);

INSERT INTO stories (title, body, image_url, badge, story_date, display_order)
VALUES
  ('Trekking in the Himalayas', 'Discover the best trekking routes and prepare for your mountain adventure with expert tips.', 'img/3.jpeg', 'Featured', '2026-05-15', 1),
  ('Cultural Heritage Sites', 'Explore the ancient temples and cultural landmarks that define Nepal''s rich history.', 'img/4.jpeg', 'Popular', '2026-05-12', 2),
  ('Adventure Activities', 'From paragliding to white-water rafting, find your next adrenaline-pumping experience.', 'img/5.jpeg', 'Trending', '2026-05-10', 3)
ON DUPLICATE KEY UPDATE title = VALUES(title);
