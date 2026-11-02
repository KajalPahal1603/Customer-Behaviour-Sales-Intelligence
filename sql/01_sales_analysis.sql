-- =====================================================
-- CUSTOMER BEHAVIOUR & SALES INTELLIGENCE
-- SQL Sales Analysis
-- Database: customer_sales_intelligence
-- Table: sales_transactions
-- =====================================================
CREATE DATABASE IF NOT EXISTS customer_sales_intelligence;

USE customer_sales_intelligence;

SELECT DATABASE();
SELECT COUNT(*) AS imported_rows
FROM customer_sales_intelligence.sales_transactions;

SELECT COUNT(*) AS imported_rows
FROM customer_sales_intelligence.sales_transactions;
SELECT COUNT(*) AS imported_rows
FROM customer_sales_intelligence.sales_transactions;
SELECT COUNT(*) AS imported_rows
FROM customer_sales_intelligence.sales_transactions;
SHOW FULL PROCESSLIST;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = ON;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SHOW CREATE TABLE customer_sales_intelligence.sales_transactions;
DESCRIBE customer_sales_intelligence.sales_transactions;
TRUNCATE TABLE customer_sales_intelligence.sales_transactions;
SELECT COUNT(*) AS total_rows
FROM customer_sales_intelligence.sales_transactions;

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/cleaned_sales.csv'
INTO TABLE customer_sales_intelligence.sales_transactions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    @InvoiceDate,
    UnitPrice,
    @CustomerID,
    Country,
    Revenue
)
SET
    InvoiceDate = NULLIF(TRIM(@InvoiceDate), ''),
    CustomerID = NULLIF(TRIM(@CustomerID), '');    
SELECT COUNT(*) AS total_rows
FROM customer_sales_intelligence.sales_transactions;    

SELECT
    COUNT(*) AS total_rows,
    MIN(InvoiceDate) AS first_date,
    MAX(InvoiceDate) AS last_date,
    SUM(CustomerID IS NULL) AS missing_customers,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM customer_sales_intelligence.sales_transactions;

SELECT
    Country,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM customer_sales_intelligence.sales_transactions
GROUP BY Country
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS sales_month,
    ROUND(SUM(Revenue), 2) AS monthly_revenue
FROM customer_sales_intelligence.sales_transactions
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY sales_month;

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS sales_month,
    ROUND(SUM(Revenue), 2) AS monthly_revenue
FROM customer_sales_intelligence.sales_transactions
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY monthly_revenue DESC;

SELECT
    Description AS product_name,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM customer_sales_intelligence.sales_transactions
WHERE Description IS NOT NULL
GROUP BY Description
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    Description AS product_name,
    SUM(Quantity) AS total_quantity_sold,
    ROUND(SUM(Revenue), 2) AS total_revenue
FROM customer_sales_intelligence.sales_transactions
WHERE Description IS NOT NULL
  AND Description NOT LIKE '%POSTAGE%'
  AND Quantity > 0
  AND UnitPrice > 0
GROUP BY Description
ORDER BY total_revenue DESC
LIMIT 10;

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS total_orders
FROM customer_sales_intelligence.sales_transactions
WHERE CustomerID IS NOT NULL
  AND InvoiceNo NOT LIKE 'C%'
  AND Quantity > 0
  AND UnitPrice > 0
GROUP BY CustomerID
ORDER BY total_orders DESC
LIMIT 10;

WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_orders
    FROM customer_sales_intelligence.sales_transactions
    WHERE CustomerID IS NOT NULL
      AND InvoiceNo NOT LIKE 'C%'
      AND Quantity > 0
      AND UnitPrice > 0
    GROUP BY CustomerID
)
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        AS repeat_customers,
    ROUND(
        100.0 * SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS repeat_customer_percentage
FROM customer_orders;

WITH order_revenue AS (
    SELECT
        InvoiceNo,
        ROUND(SUM(Revenue), 2) AS order_value
    FROM customer_sales_intelligence.sales_transactions
    WHERE InvoiceNo NOT LIKE 'C%'
      AND Quantity > 0
      AND UnitPrice > 0
    GROUP BY InvoiceNo
)
SELECT
    COUNT(*) AS total_orders,
    ROUND(AVG(order_value), 2) AS average_order_value
FROM order_revenue;