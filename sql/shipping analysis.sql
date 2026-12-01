SELECT `Ship Mode`,
       COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM cleaned_superstore
GROUP BY `Ship Mode`;

SELECT `Ship Mode`,
       SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY `Ship Mode`
ORDER BY Total_Sales DESC;

SELECT `Ship Mode`,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY `Ship Mode`
ORDER BY Total_Profit DESC;

SELECT `Ship Mode`,
       AVG(DATEDIFF(`Ship Date`, `Order Date`)) AS Avg_Shipping_Days
FROM cleaned_superstore
GROUP BY `Ship Mode`;

SELECT COUNT(DISTINCT `Order ID`) AS Delayed_Orders
FROM cleaned_superstore
WHERE DATEDIFF(`Ship Date`, `Order Date`) > 5;