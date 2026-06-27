-- =====================================================
-- Celebal Technologies Internship - Week 2
-- SQL Data Analysis using Superstore Dataset
-- Author: Aksh Jain
-- =====================================================

-- Use Database
USE celebal_week2;

-- =====================================================
-- 1. Explore Table
-- =====================================================

DESCRIBE superstore;

SELECT COUNT(*) AS Total_Records
FROM superstore;

SELECT *
FROM superstore
LIMIT 10;

-- =====================================================
-- 2. WHERE Filters
-- =====================================================

SELECT *
FROM superstore
WHERE Category='Technology';

SELECT *
FROM superstore
WHERE Region='West';

SELECT *
FROM superstore
WHERE Sales>500;

SELECT *
FROM superstore
WHERE Category='Furniture'
AND Region='East';

SELECT *
FROM superstore
WHERE Discount>0.20;

-- =====================================================
-- 3. GROUP BY
-- =====================================================

SELECT Category,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Category;

SELECT Region,
ROUND(AVG(Profit),2) AS Average_Profit
FROM superstore
GROUP BY Region;

SELECT Segment,
COUNT(*) AS Orders
FROM superstore
GROUP BY Segment;

-- =====================================================
-- 4. ORDER BY
-- =====================================================

SELECT
`Product Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
`Customer Name`,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

-- =====================================================
-- 5. Business Queries
-- =====================================================

SELECT
MONTH(STR_TO_DATE(`Order Date`,'%m/%d/%Y')) AS Month,
SUM(Sales) AS Monthly_Sales
FROM superstore
GROUP BY Month
ORDER BY Month;

SELECT
Category,
SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;

SELECT
City,
SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;

-- =====================================================
-- 6. Duplicate Records
-- =====================================================

SELECT
`Order ID`,
COUNT(*) AS Duplicate_Count
FROM superstore
GROUP BY `Order ID`
HAVING COUNT(*)>1;

-- =====================================================
-- 7. Data Validation
-- =====================================================

SELECT
COUNT(*) AS Total_Rows,
COUNT(Sales) AS Sales_Not_Null,
COUNT(Profit) AS Profit_Not_Null,
COUNT(`Customer Name`) AS Customer_Not_Null
FROM superstore;

SELECT
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore;

SELECT
ROUND(SUM(Profit),2) AS Total_Profit
FROM superstore;