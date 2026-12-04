CREATE DATABASE IF NOT EXISTS retail_sales_db;

USE retail_sales_db;

CREATE TABLE retail_sales
(
    OrderID INT PRIMARY KEY,
    CustomerID VARCHAR(20),
    OrderDate DATE,
    Region VARCHAR(20),
    City VARCHAR(50),
    Category VARCHAR(50),
    ProductName VARCHAR(100),
    Segment VARCHAR(30),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    Discount DECIMAL(5,2),
    Sales DECIMAL(10,2),
    Profit DECIMAL(10,2)
);