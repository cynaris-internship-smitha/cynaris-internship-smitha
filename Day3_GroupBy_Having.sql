-- WEEK 1 DAY 3: GROUP BY AND HAVING

-- 1. Total sales by region
SELECT Region, SUM(Sales) AS total_sales
FROM Sample_Superstore
GROUP BY Region;

-- 2. Top 10 products by quantity
SELECT "Product Name", SUM(Quantity) AS total_quantity
FROM Sample_Superstore
GROUP BY "Product Name"
ORDER BY total_quantity DESC
LIMIT 10;

-- 3. Low revenue segments
SELECT Segment, SUM(Sales) AS total_sales
FROM Sample_Superstore
GROUP BY Segment
HAVING SUM(Sales) < 100000;

-- 4. Monthly revenue
SELECT strftime('%Y-%m', "Order Date") AS month,
       SUM(Sales) AS monthly_revenue
FROM Sample_Superstore
GROUP BY month
ORDER BY month;
