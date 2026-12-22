-- Unit 5 Question 5.1
-- PL/pgSQL Stored Procedure & Function Toolkit

CREATE SCHEMA IF NOT EXISTS payroll_db;
USE payroll_db;
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Salary_Transaction;


-- Create Employee Table
CREATE TABLE Employee (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Department VARCHAR(50),
    Basic_Pay NUMERIC(10,2),
    Allowances NUMERIC(10,2),
    Deductions NUMERIC(10,2)
);

-- Create Salary Transaction Table
CREATE TABLE Salary_Transaction (
    Transaction_ID SERIAL PRIMARY KEY,
    Employee_ID INT REFERENCES Employee(Employee_ID),
    Net_Salary NUMERIC(10,2),
    Payment_Date DATE
);

-- Insert Employee Records
INSERT INTO Employee VALUES
(101, 'Rahul', 'IT', 30000, 5000, 2000),
(102, 'Priya', 'HR', 25000, 4000, 1500),
(103, 'Aman', 'IT', 35000, 6000, 2500),
(104, 'Neha', 'Sales', 28000, 3000, 1000);

-- Create Salary Function
DELIMITER //
DROP FUNCTION IF EXISTS Calculate_Salary;
CREATE FUNCTION Calculate_Salary(
    basic DECIMAL(10,2),
    allowance DECIMAL(10,2),
    deduction DECIMAL(10,2)
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN basic + allowance - deduction;
END //

DELIMITER ;

-- Test Function
SELECT Calculate_Salary(30000, 5000, 2000);

-- Create Payroll Procedure
DROP PROCEDURE IF EXISTS Process_Payroll;


-- Execute Procedure

SHOW PROCEDURE STATUS WHERE Db = 'payroll_db' AND Name = 'Process_Payroll';

-- Display Salary Records
SELECT * FROM Salary_Transaction;

-- Cursor Demonstration
DELIMITER //
DROP PROCEDURE IF EXISTS Cursor_Demo;
CREATE PROCEDURE Cursor_Demo()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_emp_id INT;
    DECLARE v_emp_name VARCHAR(100);

    -- 1. Declare cursor
    DECLARE emp_cursor CURSOR FOR 
        SELECT Employee_ID, Employee_Name FROM Employee;

    -- 2. Declare NOT FOUND handler to exit loop
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN emp_cursor;

    read_loop: LOOP
        FETCH emp_cursor INTO v_emp_id, v_emp_name;
        
        IF done THEN
            LEAVE read_loop;
        END IF;

        -- 3. MySQL equivalent of RAISE NOTICE
        SELECT CONCAT('Employee: ', v_emp_id, ', Name: ', v_emp_name) AS Output;
    END LOOP;

    CLOSE emp_cursor;
END //

DELIMITER ;

-- Run the procedure
CALL Cursor_Demo();