-- ============================================================================
-- DMart Indore Division Retail Sales Analysis - SQL Automation & KPI Queries
-- Compatible with MySQL / PostgreSQL / MS SQL Server
-- ============================================================================

CREATE DATABASE IF NOT EXISTS dmart_indore_db;
USE dmart_indore_db;

CREATE TABLE IF NOT EXISTS dmart_sales (
    Order_ID VARCHAR(20) PRIMARY KEY,
    Order_Date DATE NOT NULL,
    Month_Num INT,
    Month_Name VARCHAR(10),
    Quarter VARCHAR(5),
    Day_Type VARCHAR(15),
    Store_ID VARCHAR(15),
    Store_Name VARCHAR(60),
    District VARCHAR(30),
    City VARCHAR(30),
    Latitude DECIMAL(9,6),
    Longitude DECIMAL(9,6),
    Category VARCHAR(50),
    Customer_Segment VARCHAR(30),
    Payment_Mode VARCHAR(25),
    Quantity INT,
    MRP_Unit_INR DECIMAL(10,2),
    Discount_Pct DECIMAL(5,2),
    Sales_INR DECIMAL(12,2),
    Profit_INR DECIMAL(12,2),
    Profit_Margin_Pct DECIMAL(5,2),
    Customer_Rating DECIMAL(3,1)
);

-- Automated Reporting View for Power BI Direct Connection
CREATE OR REPLACE VIEW vw_indore_division_kpis AS
SELECT 
    District,
    Store_Name,
    Category,
    Quarter,
    Month_Name,
    Payment_Mode,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Quantity) AS Total_Units_Sold,
    ROUND(SUM(Sales_INR), 2) AS Total_Revenue_INR,
    ROUND(SUM(Profit_INR), 2) AS Total_Profit_INR,
    ROUND((SUM(Profit_INR) / SUM(Sales_INR)) * 100, 2) AS Profit_Margin_Pct,
    ROUND(AVG(Customer_Rating), 2) AS Avg_Store_Rating
FROM dmart_sales
GROUP BY District, Store_Name, Category, Quarter, Month_Name, Payment_Mode;

-- Q1. Top Performing Stores in Indore Division by Revenue & Profit Margin
SELECT 
    Store_Name,
    District,
    COUNT(Order_ID) AS Total_Orders,
    ROUND(SUM(Sales_INR) / 100000, 2) AS Revenue_Lakhs,
    ROUND(SUM(Profit_INR) / 100000, 2) AS Profit_Lakhs,
    ROUND((SUM(Profit_INR) / SUM(Sales_INR)) * 100, 2) AS Margin_Pct
FROM dmart_sales
GROUP BY Store_Name, District
ORDER BY Revenue_Lakhs DESC;

-- Q2. Category-Wise Revenue Share & Discount Impact
SELECT 
    Category,
    ROUND(SUM(Sales_INR), 2) AS Category_Sales,
    ROUND(SUM(Sales_INR) * 100.0 / (SELECT SUM(Sales_INR) FROM dmart_sales), 2) AS Revenue_Share_Pct,
    ROUND(AVG(Discount_Pct) * 100, 1) AS Avg_Discount_Pct,
    ROUND(AVG(Profit_Margin_Pct), 2) AS Avg_Margin_Pct
FROM dmart_sales
GROUP BY Category
ORDER BY Category_Sales DESC;

-- Q3. Weekend vs Weekday Sales Surge Analysis
SELECT 
    Day_Type,
    COUNT(Order_ID) AS Order_Count,
    ROUND(AVG(Sales_INR), 2) AS Avg_Basket_Value,
    ROUND(SUM(Sales_INR), 2) AS Total_Sales
FROM dmart_sales
GROUP BY Day_Type;

-- Q4. Month-over-Month (MoM) Revenue Growth Using Window Functions
WITH Monthly_Sales AS (
    SELECT 
        Month_Num,
        Month_Name,
        ROUND(SUM(Sales_INR), 2) AS Current_Month_Sales
    FROM dmart_sales
    GROUP BY Month_Num, Month_Name
)
SELECT 
    Month_Name,
    Current_Month_Sales,
    LAG(Current_Month_Sales) OVER (ORDER BY Month_Num) AS Prev_Month_Sales,
    ROUND(((Current_Month_Sales - LAG(Current_Month_Sales) OVER (ORDER BY Month_Num)) / 
           NULLIF(LAG(Current_Month_Sales) OVER (ORDER BY Month_Num), 0)) * 100, 2) AS MoM_Growth_Pct
FROM Monthly_Sales;
