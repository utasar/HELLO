-- CS3700 Fall 2026 Final Exam | TechConnect Services
-- Run once in an empty database using your SQL client's script execution mode.
-- This script does not drop or overwrite existing tables.
CREATE DATABASE IF NOT EXISTS cs3700_techconnect;
USE cs3700_techconnect;

CREATE TABLE customers (
 customer_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(50) NOT NULL,
 last_name VARCHAR(50) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 phone VARCHAR(20) NOT NULL,
 city VARCHAR(60) NOT NULL
);
CREATE TABLE technicians (
 technician_id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(50) NOT NULL,
 last_name VARCHAR(50) NOT NULL,
 specialization VARCHAR(60) NOT NULL
);
CREATE TABLE services (
 service_id INT AUTO_INCREMENT PRIMARY KEY,
 service_name VARCHAR(100) NOT NULL,
 category VARCHAR(50) NOT NULL,
 catalog_price DECIMAL(10,2) NOT NULL CHECK (catalog_price >= 0)
);
CREATE TABLE service_requests (
 request_id INT AUTO_INCREMENT PRIMARY KEY,
 customer_id INT NOT NULL,
 technician_id INT,
 request_date DATE NOT NULL,
 device_type VARCHAR(60) NOT NULL,
 status VARCHAR(20) NOT NULL DEFAULT 'Pending',
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
 FOREIGN KEY (technician_id) REFERENCES technicians(technician_id),
 CHECK (status IN ('Pending','In Progress','Completed','Cancelled'))
);
CREATE TABLE request_services (
 request_id INT NOT NULL,
 service_id INT NOT NULL,
 quantity INT NOT NULL CHECK (quantity > 0),
 unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
 PRIMARY KEY (request_id, service_id),
 FOREIGN KEY (request_id) REFERENCES service_requests(request_id),
 FOREIGN KEY (service_id) REFERENCES services(service_id)
);
CREATE TABLE payments (
 payment_id INT AUTO_INCREMENT PRIMARY KEY,
 request_id INT NOT NULL,
 payment_date DATE NOT NULL,
 amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
 payment_method VARCHAR(30) NOT NULL,
 FOREIGN KEY (request_id) REFERENCES service_requests(request_id)
);
CREATE TABLE request_audit (
 audit_id INT AUTO_INCREMENT PRIMARY KEY,
 request_id INT NOT NULL,
 old_status VARCHAR(20) NOT NULL,
 new_status VARCHAR(20) NOT NULL,
 changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (request_id) REFERENCES service_requests(request_id)
);

INSERT INTO customers (customer_id, first_name, last_name, email, phone, city) VALUES
(1, 'Maya', 'Patel', 'maya.patel@example.com', '937-555-0101', 'Dayton'),
(2, 'Alex', 'Morgan', 'alex.morgan@example.com', '937-555-0102', 'Fairborn'),
(3, 'Sarah', 'Chen', 'sarah.chen@example.com', '937-555-0103', 'Beavercreek'),
(4, 'Jordan', 'Blake', 'jordan.blake@example.com', '937-555-0104', 'Dayton'),
(5, 'Emily', 'Davis', 'emily.davis@example.com', '937-555-0105', 'Xenia'),
(6, 'Noah', 'Wilson', 'noah.wilson@example.com', '937-555-0106', 'Dayton'),
(7, 'Ava', 'Thompson', 'ava.thompson@example.com', '937-555-0107', 'Kettering'),
(8, 'Liam', 'Garcia', 'liam.garcia@example.com', '937-555-0108', 'Dayton'),
(9, 'Olivia', 'Brown', 'olivia.brown@example.com', '937-555-0109', 'Fairborn'),
(10, 'Ethan', 'Clark', 'ethan.clark@example.com', '937-555-0110', 'Beavercreek'),
(11, 'Isabella', 'Lee', 'isabella.lee@example.com', '937-555-0111', 'Dayton'),
(12, 'Lucas', 'Martin', 'lucas.martin@example.com', '937-555-0112', 'Xenia'),
(13, 'Amelia', 'Scott', 'amelia.scott@example.com', '937-555-0113', 'Dayton'),
(14, 'Mason', 'Hill', 'mason.hill@example.com', '937-555-0114', 'Kettering'),
(15, 'Harper', 'Adams', 'harper.adams@example.com', '937-555-0115', 'Dayton'),
(16, 'Elijah', 'Baker', 'elijah.baker@example.com', '937-555-0116', 'Fairborn'),
(17, 'Evelyn', 'Nelson', 'evelyn.nelson@example.com', '937-555-0117', 'Beavercreek'),
(18, 'James', 'Carter', 'james.carter@example.com', '937-555-0118', 'Dayton'),
(19, 'Abigail', 'Wright', 'abigail.wright@example.com', '937-555-0119', 'Xenia'),
(20, 'Benjamin', 'Young', 'benjamin.young@example.com', '937-555-0120', 'Dayton'),
(21, 'Sofia', 'King', 'sofia.king@example.com', '937-555-0121', 'Kettering'),
(22, 'Henry', 'Allen', 'henry.allen@example.com', '937-555-0122', 'Dayton'),
(23, 'Grace', 'Rivera', 'grace.rivera@example.com', '937-555-0123', 'Fairborn'),
(24, 'Daniel', 'Lewis', 'daniel.lewis@example.com', '937-555-0124', 'Beavercreek'),
(25, 'Chloe', 'Hall', 'chloe.hall@example.com', '937-555-0125', 'Dayton');

INSERT INTO technicians (technician_id, first_name, last_name, specialization) VALUES
(1, 'Nina', 'Reed', 'Hardware Repair'),
(2, 'Omar', 'Shah', 'Software Support'),
(3, 'Leo', 'Brooks', 'Hardware Repair'),
(4, 'Ivy', 'Kim', 'Networking'),
(5, 'Sam', 'Price', 'Data Recovery'),
(6, 'Zoe', 'Bennett', 'Software Support'),
(7, 'Max', 'Cole', 'Hardware Repair'),
(8, 'Ella', 'Ross', 'Networking');

INSERT INTO services (service_id, service_name, category, catalog_price) VALUES
(1, 'Diagnostic', 'General', 45),
(2, 'Screen Replacement', 'Hardware', 120),
(3, 'Battery Replacement', 'Hardware', 80),
(4, 'Memory Upgrade', 'Hardware', 95),
(5, 'Storage Replacement', 'Hardware', 150),
(6, 'Operating System Install', 'Software', 75),
(7, 'Malware Removal', 'Software', 90),
(8, 'Data Recovery', 'Data Recovery', 180),
(9, 'Network Setup', 'Networking', 110),
(10, 'Keyboard Replacement', 'Hardware', 65),
(11, 'Software Configuration', 'Software', 55),
(12, 'Device Cleaning', 'General', 30);

INSERT INTO service_requests (request_id, customer_id, technician_id, request_date, device_type, status) VALUES
(1001, 1, 1, '2026-11-01', 'Laptop', 'Pending'),
(1002, 2, 2, '2026-11-02', 'Desktop', 'In Progress'),
(1003, 3, 3, '2026-11-03', 'Tablet', 'Completed'),
(1004, 4, 4, '2026-11-04', 'Phone', 'Completed'),
(1005, 5, NULL, '2026-11-05', 'Router', 'Pending'),
(1006, 6, 6, '2026-11-06', 'Laptop', 'Cancelled'),
(1007, 7, 7, '2026-11-07', 'Desktop', 'Completed'),
(1008, 8, 1, '2026-11-08', 'Tablet', 'Pending'),
(1009, 9, 2, '2026-11-09', 'Phone', 'In Progress'),
(1010, 10, 3, '2026-11-10', 'Router', 'Completed'),
(1011, 11, 4, '2026-11-11', 'Laptop', 'Completed'),
(1012, 12, 5, '2026-11-12', 'Desktop', 'Pending'),
(1013, 13, 6, '2026-11-13', 'Tablet', 'Cancelled'),
(1014, 14, 7, '2026-11-14', 'Phone', 'Completed'),
(1015, 15, 1, '2026-11-15', 'Router', 'Pending'),
(1016, 16, 2, '2026-11-16', 'Laptop', 'In Progress'),
(1017, 17, 3, '2026-11-17', 'Desktop', 'Completed'),
(1018, 18, 4, '2026-11-18', 'Tablet', 'Completed'),
(1019, 19, 5, '2026-11-19', 'Phone', 'Pending'),
(1020, 20, 6, '2026-11-20', 'Router', 'Cancelled'),
(1021, 21, 7, '2026-11-21', 'Laptop', 'Completed'),
(1022, 22, 1, '2026-11-22', 'Desktop', 'Pending'),
(1023, 1, 2, '2026-11-23', 'Tablet', 'Pending'),
(1024, 2, 3, '2026-11-24', 'Phone', 'Completed'),
(1025, 3, 4, '2026-11-25', 'Router', 'Completed'),
(1026, 4, 5, '2026-11-26', 'Laptop', 'Pending'),
(1027, 5, 6, '2026-11-27', 'Desktop', 'Cancelled'),
(1028, 6, 7, '2026-11-01', 'Tablet', 'Completed'),
(1029, 7, 1, '2026-10-02', 'Phone', 'Pending'),
(1030, 8, 2, '2026-10-03', 'Router', 'In Progress'),
(1031, 9, 3, '2026-10-04', 'Laptop', 'Completed'),
(1032, 10, 4, '2026-12-05', 'Desktop', 'Completed'),
(1033, 11, 5, '2026-12-06', 'Tablet', 'Pending'),
(1034, 12, NULL, '2026-12-07', 'Phone', 'Cancelled'),
(1035, 13, NULL, '2026-12-08', 'Router', 'Completed');

INSERT INTO request_services (request_id, service_id, quantity, unit_price) VALUES
(1001, 1, 1, 45),
(1001, 2, 1, 120),
(1002, 2, 1, 120),
(1002, 3, 1, 80),
(1003, 3, 1, 80),
(1003, 4, 1, 95),
(1004, 4, 1, 95),
(1004, 5, 1, 150),
(1007, 7, 1, 90),
(1007, 8, 1, 180),
(1008, 8, 1, 180),
(1008, 9, 1, 110),
(1009, 9, 1, 110),
(1009, 10, 1, 65),
(1010, 10, 1, 65),
(1010, 11, 1, 55),
(1011, 11, 1, 55),
(1011, 12, 1, 30),
(1012, 12, 2, 30),
(1012, 1, 1, 45),
(1013, 1, 1, 45),
(1013, 2, 1, 120),
(1014, 2, 1, 120),
(1014, 3, 1, 80),
(1015, 3, 1, 80),
(1015, 4, 1, 95),
(1016, 4, 1, 95),
(1016, 5, 1, 150),
(1017, 5, 1, 150),
(1017, 6, 1, 75),
(1018, 6, 2, 75),
(1018, 7, 1, 90),
(1019, 7, 1, 90),
(1019, 8, 1, 180),
(1021, 9, 1, 110),
(1021, 10, 1, 65),
(1022, 10, 1, 65),
(1022, 11, 1, 55),
(1023, 11, 1, 55),
(1023, 12, 1, 30),
(1024, 12, 2, 30),
(1025, 1, 1, 45),
(1026, 2, 1, 120),
(1027, 3, 1, 80),
(1028, 4, 1, 95),
(1029, 5, 1, 150),
(1030, 6, 2, 75),
(1031, 7, 1, 90),
(1032, 8, 1, 180),
(1033, 9, 1, 110);

INSERT INTO payments (payment_id, request_id, payment_date, amount, payment_method) VALUES
(1, 1001, '2026-12-05', 82.5, 'Card'),
(2, 1002, '2026-12-05', 100.0, 'Card'),
(3, 1003, '2026-12-05', 87.5, 'Card'),
(4, 1004, '2026-12-05', 122.5, 'Card'),
(5, 1007, '2026-12-05', 135.0, 'Card'),
(6, 1008, '2026-12-05', 145.0, 'Card'),
(7, 1009, '2026-12-05', 87.5, 'Card'),
(8, 1010, '2026-12-05', 60.0, 'Card'),
(9, 1011, '2026-12-05', 42.5, 'Card'),
(10, 1012, '2026-12-05', 52.5, 'Card'),
(11, 1013, '2026-12-05', 165, 'Card'),
(12, 1014, '2026-12-05', 200, 'Card'),
(13, 1015, '2026-12-05', 175, 'Card'),
(14, 1016, '2026-12-05', 245, 'Card'),
(15, 1017, '2026-12-05', 225, 'Card'),
(16, 1018, '2026-12-05', 240, 'Card'),
(17, 1019, '2026-12-05', 270, 'Card'),
(18, 1021, '2026-12-05', 175, 'Card'),
(19, 1022, '2026-12-05', 120, 'Card'),
(20, 1023, '2026-12-05', 85, 'Card'),
(21, 1001, '2026-12-06', 41.25, 'Cash'),
(22, 1002, '2026-12-06', 50.0, 'Cash'),
(23, 1003, '2026-12-06', 43.75, 'Cash'),
(24, 1004, '2026-12-06', 61.25, 'Cash'),
(25, 1006, '2026-12-06', 20, 'Card');

-- End of setup.
