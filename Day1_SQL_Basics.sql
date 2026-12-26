-- Week 1 - Day 1: SQL Basics

-- 1. Display all records
SELECT *
FROM Sample_Superstore
LIMIT 10;

-- 2. Count total records
SELECT COUNT(*) AS total_records
FROM Sample_Superstore;

-- 3. Display all columns
PRAGMA table_info('Sample_Superstore');

-- 4. Display all records from Nifty 500
SELECT *
FROM ind_nifty500list
LIMIT 10;

-- 5. Count Nifty 500 records
SELECT COUNT(*) AS total_companies
FROM ind_nifty500list;
