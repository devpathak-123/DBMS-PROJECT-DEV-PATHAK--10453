-- Unit 3 Question 3.2
-- Retail Analytics Using Joins, Subqueries & Aggregates

CREATE DATABASE IF NOT EXISTS retail_db;
USE retail_db;
DROP TABLE IF EXISTS Order_Item;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Product;   

-- Create Customer Table
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(50)
);

-- Create Product Table
CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

-- Create Orders Table
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Order_Date DATE,
    FOREIGN KEY (Customer_ID)
    REFERENCES Customer(Customer_ID)
);

-- Create Order_Item Table
CREATE TABLE Order_Item (
    Item_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    FOREIGN KEY (Order_ID)
    REFERENCES Orders(Order_ID),
    FOREIGN KEY (Product_ID)
    REFERENCES Product(Product_ID)
);

-- Insert Customer Records
INSERT INTO Customer VALUES
(1, 'Rahul', 'Raipur'),
(2, 'Priya', 'Delhi'),
(3, 'Aman', 'Mumbai'),
(4, 'Neha', 'Pune'),
(5, 'Rohit', 'Jaipur');

-- Insert Product Records
INSERT INTO Product VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Mobile', 'Electronics', 20000),
(103, 'Keyboard', 'Accessories', 1500),
(104, 'Mouse', 'Accessories', 800),
(105, 'Monitor', 'Electronics', 12000),
(106, 'Printer', 'Electronics', 8000);

-- Insert Orders
INSERT INTO Orders VALUES
(201, 1, '2026-01-10'),
(202, 2, '2026-01-15'),
(203, 3, '2026-02-05'),
(204, 1, '2026-02-20'),
(205, 4, '2026-03-10');

-- Insert Order Items
INSERT INTO Order_Item VALUES
(1, 201, 101, 1),
(2, 201, 103, 2),
(3, 202, 102, 1),
(4, 203, 104, 3),
(5, 203, 105, 1),
(6, 204, 102, 2),
(7, 205, 103, 4);

-- 1. Customer-wise Order Totals
SELECT C.Customer_Name,
SUM(P.Price * OI.Quantity) AS Total_Amount
FROM Customer C
JOIN Orders O ON C.Customer_ID = O.Customer_ID
JOIN Order_Item OI ON O.Order_ID = OI.Order_ID
JOIN Product P ON OI.Product_ID = P.Product_ID
GROUP BY C.Customer_ID, C.Customer_Name;

-- 2. Products Never Ordered
SELECT P.Product_ID, P.Product_Name
FROM Product P
LEFT JOIN Order_Item OI
ON P.Product_ID = OI.Product_ID
WHERE OI.Product_ID IS NULL;

-- 3. Highest Value Order
SELECT O.Order_ID,
SUM(P.Price * OI.Quantity) AS Order_Total
FROM Orders O
JOIN Order_Item OI ON O.Order_ID = OI.Order_ID
JOIN Product P ON OI.Product_ID = P.Product_ID
GROUP BY O.Order_ID
ORDER BY Order_Total DESC
LIMIT 1;

-- 4. Monthly Revenue
SELECT
MONTH(O.Order_Date) AS Month_Number,
SUM(P.Price * OI.Quantity) AS Monthly_Revenue
FROM Orders O
JOIN Order_Item OI ON O.Order_ID = OI.Order_ID
JOIN Product P ON OI.Product_ID = P.Product_ID
GROUP BY MONTH(O.Order_Date)
ORDER BY Month_Number;

-- 5. Category-wise Sales
SELECT P.Category,
SUM(P.Price * OI.Quantity) AS Total_Sales
FROM Product P
JOIN Order_Item OI
ON P.Product_ID = OI.Product_ID
GROUP BY P.Category;

-- 6. Customers Spending Above Average
SELECT C.Customer_ID, C.Customer_Name,
SUM(P.Price * OI.Quantity) AS Total_Spending
FROM Customer C
JOIN Orders O ON C.Customer_ID = O.Customer_ID
JOIN Order_Item OI ON O.Order_ID = OI.Order_ID
JOIN Product P ON OI.Product_ID = P.Product_ID
GROUP BY C.Customer_ID, C.Customer_Name
HAVING SUM(P.Price * OI.Quantity) >
(
    SELECT AVG(Customer_Total)
    FROM (
        SELECT SUM(P2.Price * OI2.Quantity)
        AS Customer_Total
        FROM Orders O2
        JOIN Order_Item OI2
        ON O2.Order_ID = OI2.Order_ID
        JOIN Product P2
        ON OI2.Product_ID = P2.Product_ID
        GROUP BY O2.Customer_ID
    ) AS Average_Spending
);

-- 7. Display All Records
SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Item;