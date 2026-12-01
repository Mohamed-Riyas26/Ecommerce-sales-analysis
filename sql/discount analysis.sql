SELECT Category,
       AVG(Discount) AS Avg_Discount
FROM cleaned_superstore
GROUP BY Category;

SELECT Discount,
       SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Discount
ORDER BY Discount;

SELECT `Product Name`,
       AVG(Discount) AS Avg_Discount,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY `Product Name`
HAVING AVG(Discount) >= 0.30
ORDER BY Total_Profit;

SELECT Category,
       AVG(Discount) AS Avg_Discount,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Category
ORDER BY Avg_Discount DESC;

SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        ELSE 'Discounted'
    END AS Discount_Type,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Discount_Type;