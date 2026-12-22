-- Unit 1 Question 1.2
-- Relational Database Design for a Clinic

-- Create Patient Table
CREATE TABLE  IF NOT EXISTS Patient (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Phone VARCHAR(15)
);

-- Create Doctor Table
CREATE TABLE  IF NOT EXISTS Doctor (
    Doctor_ID INT PRIMARY KEY,
    Doctor_Name VARCHAR(50) NOT NULL,
    Specialization VARCHAR(50),
    Phone VARCHAR(15)
);

-- Create Appointment Table
CREATE TABLE  IF NOT EXISTS Appointment (
    Appointment_ID INT PRIMARY KEY,
    Patient_ID INT REFERENCES Patient(Patient_ID),
    Doctor_ID INT REFERENCES Doctor(Doctor_ID),
    Appointment_Date DATE,
    Status VARCHAR(20)
);

-- Create Prescription Table
CREATE TABLE  IF NOT EXISTS Prescription (
    Prescription_ID INT PRIMARY KEY,
    Patient_ID INT REFERENCES Patient(Patient_ID),
    Doctor_ID INT REFERENCES Doctor(Doctor_ID),
    Medicine VARCHAR(100),
    Dosage VARCHAR(50)
);

-- Create Billing Table
CREATE TABLE IF NOT EXISTS Billing (
    Bill_ID INT PRIMARY KEY,
    Patient_ID INT REFERENCES Patient(Patient_ID),
    Amount DECIMAL(10,2),
    Bill_Date DATE,
    Payment_Status VARCHAR(20)
);

-- Insert Patient Records
INSERT IGNORE INTO Patient VALUES
(1, 'Rahul', 22, 'Male', '9876543210'),
(2, 'Priya', 25, 'Female', '9876543211'),
(3, 'Aman', 30, 'Male', '9876543212');

-- Insert Doctor Records
INSERT IGNORE INTO Doctor VALUES
(101, 'Dr Sharma', 'Cardiologist', '9876500001'),
(102, 'Dr Verma', 'Dentist', '9876500002'),
(103, 'Dr Singh', 'Neurologist', '9876500003');

-- Insert Appointment Records
INSERT IGNORE INTO Appointment VALUES
(1, 1, 101, '2026-12-20', 'Completed'),
(2, 2, 102, '2026-12-21', 'Pending'),
(3, 3, 103, '2026-12-22', 'Completed');

-- Insert Prescription Records
INSERT IGNORE INTO Prescription VALUES
(1, 1, 101, 'Medicine A', 'Twice Daily'),
(2, 2, 102, 'Medicine B', 'Once Daily'),
(3, 3, 103, 'Medicine C', 'Twice Daily');

-- Insert Billing Records
INSERT IGNORE INTO Billing VALUES
(1, 1, 1500.00, '2026-12-20', 'Paid'),
(2, 2, 2000.00, '2026-12-21', 'Pending'),
(3, 3, 1800.00, '2026-12-22', 'Paid');

-- Display Records
SELECT * FROM Patient;
SELECT * FROM Doctor;
SELECT * FROM Appointment;
SELECT * FROM Prescription;
SELECT * FROM Billing;