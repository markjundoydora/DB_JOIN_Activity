CREATE DATABASE IF NOT EXISTS doydora_markjun_activity;
USE doydora_markjun_activity;

CREATE TABLE IF NOT EXISTS patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    contact_number VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_name VARCHAR(100),
    appointment_date DATE,
    status VARCHAR(15),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);

INSERT INTO patients (patient_id, patient_name, city, contact_number) VALUES
(101, 'Maria Santos', 'Cebu', '9123456781'),
(102, 'Juan Dela Cruz', 'Bohol', '9123456782'),
(103, 'Ana Reyes', 'Cebu', '9123456783'),
(104, 'Mark Lopez', 'Dumaguete', '9123456784'),
(105, 'Carla Gomez', 'Bohol', '9123456785');

INSERT INTO appointments (appointment_id, patient_id, doctor_name, appointment_date, status) VALUES
(201, 101, 'Dr. Garcia', '2025-03-10', 'Completed'),
(202, 102, 'Dr. Ramos', '2025-03-11', 'Scheduled'),
(203, 101, 'Dr. Cruz', '2025-03-15', 'Scheduled'),
(204, 103, 'Dr. Garcia', '2025-03-18', 'Completed');

-- PART A - BASIC JOIN
-- No. 1: 
SELECT p.patient_name, a.doctor_name
FROM patients p
INNER JOIN appointments a ON p.patient_id = a.patient_id;

-- PART B - FILTERING WITH JOIN
-- No. 2: 
SELECT p.patient_name, p.city, a.doctor_name, a.appointment_date, a.status
FROM patients p
INNER JOIN appointments a ON p.patient_id = a.patient_id
WHERE p.city = 'Cebu';

-- No. 3: 
SELECT p.patient_name, a.doctor_name, a.appointment_date, a.status
FROM patients p
INNER JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.doctor_name = 'Dr. Garcia';

-- PART C - ANALYTICAL QUERIES
-- No. 4: 
SELECT p.patient_name, a.appointment_id, a.doctor_name, a.appointment_date, a.status
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id;

-- No. 5: 
SELECT p.patient_name, a.appointment_id, a.doctor_name, a.appointment_date, a.status
FROM patients p
RIGHT JOIN appointments a ON p.patient_id = a.patient_id;