SELECT * FROM `sales-analysis-492400.Superstore_sales.Superstore` LIMIT 1000

-- Total Revenue 
SELECT SUM(Sales) AS Total_Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`;

-- Total Profit 
SELECT SUM(Profit) AS Total_Profit
FROM `sales-analysis-492400.Superstore_sales.Superstore`;

-- Revenue by Region 
SELECT Region, SUM(Sales) AS Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY Region
ORDER BY Revenue DESC;

-- Revenue by Product Category 
SELECT Category, SUM(Sales) AS Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY Category
ORDER BY Revenue DESC;

-- Revenue by Product Sub-Category 
SELECT `Sub-Category` AS SubCategory, SUM(Sales) AS Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY `Sub-Category`
ORDER BY Revenue DESC;

-- Monthly Sales Trend
-- Monthly Revenue
SELECT
  EXTRACT(YEAR FROM `Order Date`) AS Year,
  EXTRACT(MONTH FROM `Order Date`) AS Month,
  SUM(Sales) AS Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY Year, Month
ORDER BY Year, Month;

-- Top 20 Customers by Revenue 
SELECT `Customer ID`, SUM(Sales) AS Total_Spent
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY `Customer ID`
ORDER BY Total_Spent DESC
LIMIT 20;

-- Profit Margin by Category
SELECT Category,
       SUM(Profit)/SUM(Sales) AS Profit_Margin
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY Category
ORDER BY Profit_Margin DESC;

-- Revenue by Customer Segement 
SELECT Segment, SUM(Sales) AS Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY Segment
ORDER BY Revenue DESC;

-- Revenue by Ship-mode 
SELECT `Ship Mode`, SUM(Sales) AS Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY `Ship Mode`
ORDER BY Revenue DESC;

-- Revenue by Sub-Category within Region 
SELECT Region, `Sub-Category`, SUM(Sales) AS Revenue
FROM `sales-analysis-492400.Superstore_sales.Superstore`
GROUP BY Region, `Sub-Category`
ORDER BY Region, Revenue DESC;
