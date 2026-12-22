-- Unit 4 Question 4.3
-- Transaction Schedule & Concurrency Control

CREATE DATABASE IF NOT EXISTS transaction_db4;
USE transaction_db4;
DROP TABLE IF EXISTS Bank_Account;
DROP TABLE IF EXISTS Transaction_Log;
DROP TABLE IF EXISTS Transaction_Schedule;
DROP TABLE IF EXISTS Transaction_Conflict;
DROP TABLE IF EXISTS Transaction_Resolution;
DROP TABLE IF EXISTS Transaction_Deadlock;
SET autocommit = 0;

-- Create Bank Account Table
CREATE TABLE Bank_Account (
    Account_ID INT PRIMARY KEY,
    Account_Name VARCHAR(50),
    Balance DECIMAL(10,2)
);

-- Insert Records
INSERT INTO Bank_Account VALUES
(101, 'Rahul', 10000),
(102, 'Priya', 15000),
(103, 'Aman', 20000);

-- Display Records
SELECT * FROM Bank_Account;

-- Transaction 1: Transfer 1000
START TRANSACTION;

UPDATE Bank_Account
SET Balance = Balance - 1000
WHERE Account_ID = 101;

UPDATE Bank_Account
SET Balance = Balance + 1000
WHERE Account_ID = 102;

COMMIT;

-- Display Updated Records
SELECT * FROM Bank_Account;

-- Transaction 2: Transfer 2000
START TRANSACTION;

UPDATE Bank_Account
SET Balance = Balance - 2000
WHERE Account_ID = 102;

UPDATE Bank_Account
SET Balance = Balance + 2000
WHERE Account_ID = 103;

COMMIT;

-- Display Updated Records
SELECT * FROM Bank_Account;

-- Demonstrate ROLLBACK
START TRANSACTION;

UPDATE Bank_Account
SET Balance = Balance - 500
WHERE Account_ID = 101;

ROLLBACK;

-- Check Balance After Rollback
SELECT * FROM Bank_Account;

-- Demonstrate Locking
START TRANSACTION;

SELECT *
FROM Bank_Account
WHERE Account_ID = 101
FOR UPDATE;

UPDATE Bank_Account
SET Balance = Balance - 500
WHERE Account_ID = 101;

COMMIT;

-- Final Account Records
SELECT * FROM Bank_Account;