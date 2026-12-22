-- Unit 3 Question 3.1
-- Academic Records: DDL, DML & Constraints

CREATE DATABASE IF NOT EXISTS academic_db;
USE academic_db;
DROP TABLE IF EXISTS ENROLLMENT;
DROP TABLE IF EXISTS STUDENT;
   
DROP TABLE IF EXISTS FACULTY;
DROP TABLE IF EXISTS COURSE;
DROP TABLE IF EXISTS DEPARTMENT;

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Dept_ID INT,
    Email VARCHAR(100) UNIQUE,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

CREATE TABLE Faculty (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(50) NOT NULL,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50) NOT NULL,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Department(Dept_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Grade VARCHAR(5),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

-- Insert Departments
INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'Mechanical');

-- Insert Students
INSERT INTO Student VALUES
(101, 'Rahul', 1, 'rahul@gmail.com'),
(102, 'Priya', 1, 'priya@gmail.com'),
(103, 'Aman', 2, 'aman@gmail.com'),
(104, 'Neha', 2, 'neha@gmail.com'),
(105, 'Rohit', 3, 'rohit@gmail.com'),
(106, 'Anjali', 3, 'anjali@gmail.com'),
(107, 'Karan', 1, 'karan@gmail.com'),
(108, 'Sneha', 2, 'sneha@gmail.com');

-- Insert Faculty
INSERT INTO Faculty VALUES
(201, 'Dr Sharma', 1),
(202, 'Dr Verma', 2),
(203, 'Dr Singh', 3),
(204, 'Dr Gupta', 1);

-- Insert Courses
INSERT INTO Course VALUES
(301, 'DBMS', 1),
(302, 'Python', 1),
(303, 'Java', 1),
(304, 'Networking', 2),
(305, 'C Programming', 2),
(306, 'Mechanics', 3);

-- Insert Enrollments
INSERT INTO Enrollment VALUES
(1, 101, 301, 'A'),
(2, 102, 302, 'A+'),
(3, 103, 304, 'B'),
(4, 104, 305, 'A'),
(5, 105, 306, 'B+'),
(6, 106, 306, 'A'),
(7, 107, 303, 'A+'),
(8, 101, 302, 'B'),
(9, 102, 301, 'A'),
(10, 103, 305, 'A+'),
(11, 104, 304, 'B'),
(12, 105, 305, 'A');

-- ALTER Operation
ALTER TABLE Student
ADD Phone VARCHAR(15);

-- UPDATE Records
UPDATE Student
SET Phone = '9876543210'
WHERE Student_ID = 101;

UPDATE Student
SET Student_Name = 'Rahul Kumar'
WHERE Student_ID = 101;

-- Safely Delete Student 108
DELETE FROM Student
WHERE Student_ID = 108;

-- Display Records
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Faculty;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- Constraint Demonstration
-- Duplicate Student_ID will be rejected:
-- INSERT INTO Student VALUES
-- (101, 'Test', 1, 'test@gmail.com', '9999999999');

-- Invalid Dept_ID will be rejected:
-- INSERT INTO Student VALUES
-- (110, 'Test', 99, 'test2@gmail.com', '9999999999');