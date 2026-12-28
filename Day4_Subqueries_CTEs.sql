-- WEEK 1 DAY 4: SUBQUERIES AND CTEs

-- 1. Products with sales above average
SELECT "Product Name", SUM(Sales) AS total_sales
FROM Sample_Superstore
GROUP BY "Product Name"
HAVING SUM(Sales) > (
    SELECT AVG(Sales)
    FROM Sample_Superstore
);

-- 2. Top product by region
WITH ProductSales AS (
    SELECT Region, "Product Name",
           SUM(Sales) AS total_sales
    FROM Sample_Superstore
    GROUP BY Region, "Product Name"
)
SELECT *
FROM ProductSales
ORDER BY Region, total_sales DESC;

-- 3. Rank products by sales
WITH ProductRank AS (
    SELECT "Product Name",
           SUM(Sales) AS total_sales,
           RANK() OVER (ORDER BY SUM(Sales) DESC) AS sales_rank
    FROM Sample_Superstore
    GROUP BY "Product Name"
)
SELECT *
FROM ProductRank
WHERE sales_rank <= 10;
