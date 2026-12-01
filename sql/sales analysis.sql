SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM cleaned_superstore;

SELECT
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM cleaned_superstore;

SELECT
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`),
        2
    ) AS Average_Order_Value
FROM cleaned_superstore;

SELECT
    YEAR(`Order Date`) AS Order_Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM cleaned_superstore
GROUP BY YEAR(`Order Date`)
ORDER BY Order_Year;

SELECT
    YEAR(`Order Date`) AS Order_Year,
    MONTH(`Order Date`) AS Order_Month,
    MONTHNAME(`Order Date`) AS Month_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM cleaned_superstore
GROUP BY
    YEAR(`Order Date`),
    MONTH(`Order Date`),
    MONTHNAME(`Order Date`)
ORDER BY
    Order_Year,
    Order_Month;

SELECT
    `Order ID`,
    ROUND(SUM(Sales), 2) AS Order_Total
FROM cleaned_superstore
GROUP BY `Order ID`
ORDER BY Order_Total DESC
LIMIT 10;

SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
        (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100,
        2
    ) AS Profit_Margin_Percentage
FROM cleaned_superstore;

SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM cleaned_superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;