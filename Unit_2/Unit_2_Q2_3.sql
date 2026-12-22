-- Unit 2 Question 2.3
-- Relational Algebra Query Workbench

-- Create Department Table
DROP TABLE IF EXISTS Department;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Course;  
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Student_Skill;
DROP TABLE IF EXISTS Company;
DROP TABLE IF EXISTS Job;
DROP TABLE IF EXISTS Application;
DROP TABLE IF EXISTS Interview;
CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

-- Create Student Table
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Dept_ID INT REFERENCES Department(Dept_ID)
);

-- Create Course Table
CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Title VARCHAR(50),
    Dept_ID INT REFERENCES Department(Dept_ID)
);

-- Create Enrollment Table
CREATE TABLE Enrollment (
    Student_ID INT REFERENCES Student(Student_ID),
    Course_ID INT REFERENCES Course(Course_ID),
    Grade VARCHAR(5),
    PRIMARY KEY (Student_ID, Course_ID)
);

-- Insert Department Records
INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'Mechanical');

-- Insert Student Records
INSERT INTO Student VALUES
(101, 'Rahul', 1),
(102, 'Priya', 1),
(103, 'Aman', 2),
(104, 'Neha', 2);

-- Insert Course Records
INSERT INTO Course VALUES
(201, 'DBMS', 1),
(202, 'Python', 1),
(203, 'Java', 1),
(204, 'Networking', 2),
(205, 'C Programming', 2);

-- Insert Enrollment Records
INSERT INTO Enrollment VALUES
(101, 201, 'A'),
(101, 202, 'A'),
(101, 203, 'B'),
(102, 201, 'B'),
(102, 202, 'A'),
(103, 204, 'A'),
(103, 205, 'B'),
(104, 204, 'A');

-- 1. Students of a Department
SELECT *
FROM Student
WHERE Dept_ID = 1;

-- 2. Students Enrolled in a Course
SELECT S.Student_ID, S.Name, E.Course_ID, E.Grade
FROM Student S
JOIN Enrollment E
ON S.Student_ID = E.Student_ID
WHERE E.Course_ID = 201;

-- 3. Courses with No Enrollments
SELECT *
FROM Course C
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Course_ID = C.Course_ID
);

-- 4. Students Enrolled in Every Course
-- Offered by Department 1
SELECT S.Student_ID, S.Name
FROM Student S
WHERE S.Dept_ID = 1
AND NOT EXISTS (
    SELECT C.Course_ID
    FROM Course C
    WHERE C.Dept_ID = 1
    AND NOT EXISTS (
        SELECT 1
        FROM Enrollment E
        WHERE E.Student_ID = S.Student_ID
        AND E.Course_ID = C.Course_ID
    )
);

-- 5. Students Enrolled in Either of Two Courses
SELECT DISTINCT S.Student_ID, S.Name
FROM Student S
JOIN Enrollment E
ON S.Student_ID = E.Student_ID
WHERE E.Course_ID IN (201, 202);

-- 6. Display All Records
SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;