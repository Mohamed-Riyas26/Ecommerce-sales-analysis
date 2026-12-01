SELECT COUNT(*) AS Total_Records
FROM superstore;

SELECT
    `Row ID`,
    COUNT(*) AS Duplicate_Count
FROM superstore
GROUP BY `Row ID`
HAVING COUNT(*) > 1;

SELECT
    SUM(`Order ID` IS NULL) AS Missing_Order_ID,
    SUM(`Order Date` IS NULL) AS Missing_Order_Date,
    SUM(`Customer ID` IS NULL) AS Missing_Customer_ID,
    SUM(`Product ID` IS NULL) AS Missing_Product_ID,
    SUM(`Sales` IS NULL) AS Missing_Sales,
    SUM(`Profit` IS NULL) AS Missing_Profit
FROM superstore;


SELECT *
FROM superstore
WHERE
    `Sales` < 0
    OR `Quantity` <= 0
    OR `Discount` < 0
    OR `Discount` > 1;

SELECT *
FROM superstore
WHERE `Ship Date` < `Order Date`;

SELECT DISTINCT Category
FROM superstore;

SELECT DISTINCT `Ship Mode`
FROM superstore;