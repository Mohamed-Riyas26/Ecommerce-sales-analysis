CREATE DATABASE Ecommerce_Sales_Analysis;
USE Ecommerce_Sales_Analysis;
CREATE TABLE superstore (
    `Row ID` INT,
    `Order ID` VARCHAR(20),
    `Order Date` DATE,
    `Ship Date` DATE,
    `Ship Mode` VARCHAR(30),
    `Customer ID` VARCHAR(20),
    `Customer Name` VARCHAR(100),
    `Segment` VARCHAR(30),
    `Country` VARCHAR(50),
    `City` VARCHAR(100),
    `State` VARCHAR(100),
    `Postal Code` INT NULL,
    `Region` VARCHAR(30),
    `Product ID` VARCHAR(30),
    `Category` VARCHAR(50),
    `Sub-Category` VARCHAR(50),
    `Product Name` VARCHAR(255),
    `Sales` DECIMAL(12,2),
    `Quantity` INT,
    `Discount` DECIMAL(5,2),
    `Profit` DECIMAL(12,4)
);
SHOW TABLES;

DESCRIBE cleaned_superstore;

SELECT * FROM cleaned_superstore LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM cleaned_superstore;

