SELECT COUNT(DISTINCT `Customer ID`) AS Total_Customers
FROM cleaned_superstore;

SELECT `Customer Name`,
       SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT `Customer Name`,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY `Customer Name`
ORDER BY Total_Profit DESC
LIMIT 10;

SELECT Segment,
       SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Segment;

SELECT `Customer Name`,
       COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM cleaned_superstore
GROUP BY `Customer Name`
HAVING COUNT(DISTINCT `Order ID`) > 5
ORDER BY Total_Orders DESC;

