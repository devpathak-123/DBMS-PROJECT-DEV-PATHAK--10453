-- Unit 1 Question 1.1
-- University Database Blueprint
CREATE DATABASE  IF NOT EXISTS UniversityDB;
USE UniversityDB;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Department;    
CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL
);

CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Dept_ID INT REFERENCES Department(Dept_ID),
    Email VARCHAR(100)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Dept_ID INT REFERENCES Department(Dept_ID)
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Course_ID INT REFERENCES Course(Course_ID),
    Grade VARCHAR(5)
);

-- Insert Department Records

INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Mechanical');

-- Insert Student Records

INSERT INTO Student VALUES
(101, 'Rahul', 1, 'rahul@gmail.com'),
(102, 'Aman', 2, 'aman@gmail.com'),
(103, 'Priya', 1, 'priya@gmail.com');

-- Insert Course Records

INSERT INTO Course VALUES
(201, 'DBMS', 1),
(202, 'Python', 1),
(203, 'Networking', 2);

-- Insert Enrollment Records

INSERT INTO Enrollment VALUES
(1, 101, 201, 'A'),
(2, 102, 203, 'B'),
(3, 103, 202, 'A+');

-- Display Records

SELECT * FROM Department;

SELECT * FROM Student;

SELECT * FROM Course;

SELECT * FROM Enrollment;