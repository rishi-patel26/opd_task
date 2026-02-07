-- Sample data for OPD Mini Module
-- Run this after the application creates the tables

USE opd_db;

-- Insert sample patients
INSERT INTO patient (name, gender, age, phone) VALUES
('John Doe', 'Male', 35, '9876543210'),
('Jane Smith', 'Female', 28, '9876543211'),
('Robert Johnson', 'Male', 45, '9876543212'),
('Emily Davis', 'Female', 32, '9876543213'),
('Michael Brown', 'Male', 50, '9876543214');

-- Insert sample appointments (adjust dates as needed)
INSERT INTO appointment (patient_id, appointment_time, doctor_name, status) VALUES
(1, NOW(), 'Dr. Sarah Wilson', 'SCHEDULED'),
(2, NOW() + INTERVAL 1 HOUR, 'Dr. James Anderson', 'SCHEDULED'),
(3, NOW() + INTERVAL 2 HOUR, 'Dr. Sarah Wilson', 'SCHEDULED'),
(4, NOW() - INTERVAL 1 DAY, 'Dr. James Anderson', 'COMPLETED'),
(5, NOW() - INTERVAL 2 DAY, 'Dr. Sarah Wilson', 'COMPLETED');

-- Insert sample consultations for completed appointments
INSERT INTO consultation (appointment_id, blood_pressure, temperature, notes, completed) VALUES
(4, '120/80', '98.6', 'Patient is healthy. Prescribed vitamin supplements.', true),
(5, '130/85', '99.1', 'Mild fever. Prescribed antibiotics for 5 days.', true);
