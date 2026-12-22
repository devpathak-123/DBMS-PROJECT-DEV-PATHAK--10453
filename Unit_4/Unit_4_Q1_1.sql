-- Unit 4 Question 4.2
-- Normalization Case Study: 1NF to BCNF

CREATE DATABASE IF NOT EXISTS normalization_db4;
USE normalization_db4;
DROP TABLE IF EXISTS Order_Details;
DROP TABLE IF EXISTS Order_Items_4;
DROP TABLE IF EXISTS Final_Orders_4;
DROP TABLE IF EXISTS Products_4;
DROP TABLE IF EXISTS Customers_4;
DROP TABLE IF EXISTS Orders_4;

-- Original Table (1NF)
CREATE TABLE Order_Details (
    Order_ID INT,
    Order_Date DATE,
    Customer_ID INT,
    Customer_Name VARCHAR(50),
    Customer_City VARCHAR(50),
    Product_ID INT,
    Product_Name VARCHAR(50),
    Unit_Price DECIMAL(10,2),
    Quantity INT,
    PRIMARY KEY (Order_ID, Product_ID)
);

-- Insert Sample Records
INSERT INTO Order_Details VALUES
(1, '2026-01-10', 101, 'Rahul', 'Raipur', 201, 'Laptop', 50000, 1),
(1, '2026-01-10', 101, 'Rahul', 'Raipur', 202, 'Mouse', 800, 2),
(2, '2026-01-15', 102, 'Priya', 'Delhi', 201, 'Laptop', 50000, 1),
(2, '2026-01-15', 102, 'Priya', 'Delhi', 203, 'Keyboard', 1500, 1),
(3, '2026-02-05', 103, 'Aman', 'Mumbai', 204, 'Monitor', 12000, 2);

-- Display Original Table
SELECT * FROM Order_Details;

-- 2NF: Create Orders Table
CREATE TABLE Orders_4 (
    Order_ID INT PRIMARY KEY,
    Order_Date DATE,
    Customer_ID INT,
    Customer_Name VARCHAR(50),
    Customer_City VARCHAR(50)
);

INSERT INTO Orders_4
SELECT DISTINCT Order_ID, Order_Date,
Customer_ID, Customer_Name, Customer_City
FROM Order_Details;

-- 2NF: Create Products Table
CREATE TABLE Products_4 (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Unit_Price DECIMAL(10,2)
);

INSERT INTO Products_4
SELECT DISTINCT Product_ID, Product_Name, Unit_Price
FROM Order_Details;

-- 2NF: Create Order Items Table
CREATE TABLE Order_Items_4 (
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    PRIMARY KEY (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES Orders_4(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Products_4(Product_ID)
);

INSERT INTO Order_Items_4
SELECT Order_ID, Product_ID, Quantity
FROM Order_Details;

-- 3NF: Create Customer Table
CREATE TABLE Customers_4 (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Customer_City VARCHAR(50)
);

INSERT INTO Customers_4
SELECT DISTINCT Customer_ID, Customer_Name, Customer_City
FROM Order_Details;

-- Final 3NF Orders Table
CREATE TABLE Final_Orders_4 (
    Order_ID INT PRIMARY KEY,
    Order_Date DATE,
    Customer_ID INT,
    FOREIGN KEY (Customer_ID)
    REFERENCES Customers_4(Customer_ID)
);

INSERT INTO Final_Orders_4
SELECT DISTINCT Order_ID, Order_Date, Customer_ID
FROM Order_Details;

-- Display Normalized Tables
SELECT * FROM Customers_4;
SELECT * FROM Final_Orders_4;
SELECT * FROM Products_4;
SELECT * FROM Order_Items_4;

-- Verify Final Data Using JOIN
SELECT
    O.Order_ID,
    O.Order_Date,
    C.Customer_Name,
    C.Customer_City,
    P.Product_Name,
    P.Unit_Price,
    I.Quantity
FROM Final_Orders_4 O
JOIN Customers_4 C
ON O.Customer_ID = C.Customer_ID
JOIN Order_Items_4 I
ON O.Order_ID = I.Order_ID
JOIN Products_4 P
ON I.Product_ID = P.Product_ID;