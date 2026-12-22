-- Unit 2 Question 2.1
-- ER Model for a Campus Placement System

-- Create Department Table
CREATE DATABASE IF NOT EXISTS placement_db;
USE placement_db;
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Student_Skill; 
DROP TABLE IF EXISTS Company;
DROP TABLE IF EXISTS Job;
DROP TABLE IF EXISTS Application;
DROP TABLE IF EXISTS Interview;
CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50) NOT NULL
);

-- Create Student Table
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    First_Name VARCHAR(50),
    Last_Name VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    Dept_ID INT REFERENCES Department(Dept_ID),
    DOB DATE
);

-- Create Student Skills Table
CREATE TABLE Student_Skill (
    Student_ID INT REFERENCES Student(Student_ID),
    Skill VARCHAR(50),
    PRIMARY KEY (Student_ID, Skill)
);

-- Create Company Table
CREATE TABLE Company (
    Company_ID INT PRIMARY KEY,
    Company_Name VARCHAR(100),
    Location VARCHAR(100)
);

-- Create Job Table
CREATE TABLE Job (
    Job_ID INT PRIMARY KEY,
    Job_Title VARCHAR(100),
    Salary DECIMAL(10,2),
    Company_ID INT REFERENCES Company(Company_ID)
);

-- Create Application Table
CREATE TABLE Application (
    Application_ID INT PRIMARY KEY,
    Student_ID INT REFERENCES Student(Student_ID),
    Job_ID INT REFERENCES Job(Job_ID),
    Apply_Date DATE,
    Status VARCHAR(30),
    UNIQUE (Student_ID, Job_ID)
);

-- Create Interview Table
CREATE TABLE Interview (
    Interview_ID INT PRIMARY KEY,
    Application_ID INT REFERENCES Application(Application_ID),
    Interview_Date DATE,
    Interview_Round INT,
    Result VARCHAR(30)
);

-- Insert Department Records
INSERT INTO Department VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Mechanical');

-- Insert Student Records
INSERT INTO Student VALUES
(101, 'Rahul', 'Sharma', 'rahul@gmail.com', 1, '2005-05-10'),
(102, 'Priya', 'Verma', 'priya@gmail.com', 2, '2004-08-15'),
(103, 'Aman', 'Singh', 'aman@gmail.com', 1, '2005-01-20');

-- Insert Student Skills
INSERT INTO Student_Skill VALUES
(101, 'Python'),
(101, 'Java'),
(102, 'SQL'),
(103, 'C++');

-- Insert Company Records
INSERT INTO Company VALUES
(201, 'TCS', 'Mumbai'),
(202, 'Infosys', 'Pune'),
(203, 'Wipro', 'Bangalore');

-- Insert Job Records
INSERT INTO Job VALUES
(301, 'Software Developer', 500000, 201),
(302, 'Web Developer', 450000, 202),
(303, 'Data Analyst', 400000, 203);

-- Insert Application Records
INSERT INTO Application VALUES
(401, 101, 301, '2026-12-01', 'Selected'),
(402, 102, 302, '2026-12-02', 'Pending'),
(403, 103, 303, '2026-12-03', 'Rejected');

-- Insert Interview Records
INSERT INTO Interview VALUES
(501, 401, '2026-12-10', 1, 'Passed'),
(502, 402, '2026-12-11', 1, 'Pending'),
(503, 403, '2026-12-12', 1, 'Failed');

-- Display Records
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Student_Skill;
SELECT * FROM Company;
SELECT * FROM Job;
SELECT * FROM Application;
SELECT * FROM Interview;