-- CYNARIS INTERNSHIP
-- WEEK 1 - DAY 2: SQL JOINS

-- 1. Check available columns
PRAGMA table_info('Sample_Superstore');

-- 2. INNER JOIN: Match orders with customers
SELECT
    s."Order ID",
    s."Customer ID",
    s."Customer Name",
    s.Sales
FROM Sample_Superstore s
INNER JOIN Sample_Superstore s2
ON s."Customer ID" = s2."Customer ID"
LIMIT 20;

-- 3. LEFT JOIN: Keep all records from the left table
SELECT
    s."Order ID",
    s."Customer ID",
    s."Customer Name",
    s.Region
FROM Sample_Superstore s
LEFT JOIN Sample_Superstore s2
ON s."Customer ID" = s2."Customer ID"
LIMIT 20;

-- 4. Count total orders
SELECT COUNT(*) AS total_orders
FROM Sample_Superstore;

-- 5. Check unique orders
SELECT COUNT(DISTINCT "Order ID") AS unique_orders
FROM Sample_Superstore;
