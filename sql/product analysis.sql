USE Ecommerce_Sales_Analysis;

SELECT Category,
       SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY Category;

SELECT `Product Name`,
       SUM(Sales) AS Total_Sales
FROM cleaned_superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT `Product Name`,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY `Product Name`
ORDER BY Total_Profit DESC
LIMIT 10;

SELECT `Product Name`,
       SUM(Sales) AS Total_Sales,
       SUM(Profit) AS Total_Profit
FROM cleaned_superstore
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY Total_Profit;

