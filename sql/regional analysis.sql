SELECT Region,
       SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

SELECT Region,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Region
ORDER BY Total_Profit DESC;

SELECT State,
       SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY State
ORDER BY Total_Sales DESC;

SELECT City,
       SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT Region,
       SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Region;