-- Unit 5 Question 5.3
-- Database Backup and Recovery

CREATE SCHEMA IF NOT EXISTS ecommerce_db;
USE ecommerce_db;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Product;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS Order_Details;



-- Create Customer Table
CREATE TABLE Customer (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    Email VARCHAR(100)
);

-- Create Product Table
CREATE TABLE Product (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(50),
    Price NUMERIC(10,2)
);

-- Create Orders Table
CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT REFERENCES Customer(Customer_ID),
    Order_Date DATE,
    Total_Amount NUMERIC(10,2)
);

-- Create Order Details Table
CREATE TABLE Order_Details (
    Detail_ID INT PRIMARY KEY,
    Order_ID INT REFERENCES Orders(Order_ID),
    Product_ID INT REFERENCES Product(Product_ID),
    Quantity INT
);

-- Insert Customer Records
INSERT INTO Customer VALUES
(1, 'Rahul', 'rahul@gmail.com'),
(2, 'Priya', 'priya@gmail.com'),
(3, 'Aman', 'aman@gmail.com');

-- Insert Product Records
INSERT INTO Product VALUES
(101, 'Laptop', 50000),
(102, 'Mobile', 20000),
(103, 'Keyboard', 1500);

-- Insert Order Records
INSERT INTO Orders VALUES
(201, 1, '2026-12-10', 51500),
(202, 2, '2026-12-11', 20000),
(203, 3, '2026-12-12', 1500);

-- Insert Order Details
INSERT INTO Order_Details VALUES
(1, 201, 101, 1),
(2, 201, 103, 1),
(3, 202, 102, 1),
(4, 203, 103, 1);

-- Display Records
SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Details;

-- Verify Record Counts
SELECT COUNT(*) AS Total_Customers FROM Customer;
SELECT COUNT(*) AS Total_Products FROM Product;
SELECT COUNT(*) AS Total_Orders FROM Orders;
SELECT COUNT(*) AS Total_Order_Details FROM Order_Details;

-- Display Complete Order Information
SELECT
    O.Order_ID,
    C.Customer_Name,
    P.Product_Name,
    OD.Quantity,
    P.Price
FROM Orders O
JOIN Customer C
ON O.Customer_ID = C.Customer_ID
JOIN Order_Details OD
ON O.Order_ID = OD.Order_ID
JOIN Product P
ON OD.Product_ID = P.Product_ID;

-- MongoDB Document Representation
/*
{
  "Order_ID": 201,
  "Customer": {
    "Customer_ID": 1,
    "Customer_Name": "Rahul",
    "Email": "rahul@gmail.com"
  },
  "Order_Date": "2026-12-10",
  "Items": [
    {
      "Product_ID": 101,
      "Product_Name": "Laptop",
      "Quantity": 1,
      "Price": 50000
    },
    {
      "Product_ID": 103,
      "Product_Name": "Keyboard",
      "Quantity": 1,
      "Price": 1500
    }
  ],
  "Total_Amount": 51500
}
*/