-- =====================================================
-- =====================================================
-- PROJECT TITLE : AMAZON MART DATA QUERY BY SQL
-- AUTHOR        : SANTOSH SUNAR
-- ROLE          : DATA ANALYST / SQL DEVELOPER
-- DATABASE      : MySQL
-- =====================================================

-- =====================================================
-- 1. CREATE DATABASE
-- =====================================================
DROP DATABASE IF EXISTS amazon_mart;
CREATE DATABASE amazon_mart;
USE amazon_mart;

-- =====================================================
-- 2. CREATE TABLE
-- =====================================================
CREATE TABLE amazon_sales (
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    region VARCHAR(100),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2),
    ship_mode VARCHAR(100)
);

-- =====================================================

-- =====================================================
-- 3. DATA INSERTION (यहाँ राख्नुहोस्)
-- =====================================================

INSERT INTO amazon_sales (order_id, order_date, ship_date, customer_name, segment, country, city, state, region, category, sub_category, product_name, sales, quantity, discount, profit, ship_mode) VALUES
('OD-101', '2026-01-15', '2026-01-20', 'Santosh Sunar', 'Consumer', 'United States', 'New York', 'New York', 'East', 'Technology', 'Phones', 'iPhone 15 Pro', 6500.00, 2, 0.00, 450.00, 'Standard Class'),
('OD-102', '2026-02-10', '2026-02-12', 'Ram Bahadur', 'Corporate', 'United States', 'Los Angeles', 'California', 'West', 'Furniture', 'Chairs', 'Office Chair XL', 450.00, 1, 0.10, 80.00, 'Second Class'),
('OD-103', '2026-03-05', '2026-03-08', 'Sita Thapa', 'Consumer', 'United States', 'Chicago', 'Illinois', 'Central', 'Office Supplies', 'Paper', 'Premium Copy Paper', 85.50, 4, 0.00, 25.00, 'First Class'),
('OD-104', '2026-04-12', '2026-04-17', 'Gopal Verma', 'Home Office', 'United States', 'Houston', 'Texas', 'Central', 'Technology', 'Accessories', 'Wireless Mouse', 120.00, 3, 0.60, -15.00, 'Standard Class'),
('OD-105', '2026-05-01', '2026-05-04', 'Santosh Sunar', 'Consumer', 'United States', 'New York', 'New York', 'East', 'Furniture', 'Tables', 'Wooden Dining Table', 5200.00, 1, 0.15, 350.00, 'Second Class');


-- =====================================================

SELECT * FROM amazon_sales WHERE order_id IS NULL OR sales IS NULL OR profit IS NULL;
-- =====================================================
-- 4. DATA CLEANING
-- =====================================================

-- CHECK NULL VALUES
SELECT * FROM amazon_sales WHERE order_id IS NULL OR sales IS NULL OR profit IS NULL;

-- CHECK DUPLICATES
SELECT order_id, COUNT(*) AS duplicate_count FROM amazon_sales GROUP BY order_id HAVING COUNT(*) > 1;

-- CHECK NEGATIVE PROFIT
SELECT * FROM amazon_sales WHERE profit < 0;

-- CHECK INVALID SALES
SELECT * FROM amazon_sales WHERE sales <= 0;

-- CHECK INVALID QUANTITY
SELECT * FROM amazon_sales WHERE quantity <= 0;


-- =====================================================
-- 5. BASIC KPI ANALYSIS
-- =====================================================

-- TOTAL SALES, PROFIT, ORDERS
SELECT ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit, COUNT(DISTINCT order_id) AS total_orders FROM amazon_sales;

-- TOTAL CUSTOMERS
SELECT COUNT(DISTINCT customer_name) AS total_customers FROM amazon_sales;

-- AVERAGE ORDER VALUE
SELECT ROUND(SUM(sales) / COUNT(DISTINCT order_id),2) AS average_order_value FROM amazon_sales;

-- TOTAL QUANTITY SOLD
SELECT SUM(quantity) AS total_quantity_sold FROM amazon_sales;


-- =====================================================
-- 6. SALES TREND ANALYSIS
-- =====================================================

-- MONTHLY SALES TREND
SELECT YEAR(order_date) AS year, MONTH(order_date) AS month, ROUND(SUM(sales),2) AS monthly_sales FROM amazon_sales GROUP BY year, month ORDER BY year, month;

-- YEARLY SALES TREND
SELECT YEAR(order_date) AS year, ROUND(SUM(sales),2) AS yearly_sales FROM amazon_sales GROUP BY year ORDER BY year;

-- MONTHLY PROFIT TREND
SELECT YEAR(order_date) AS year, MONTH(order_date) AS month, ROUND(SUM(profit),2) AS monthly_profit FROM amazon_sales GROUP BY year, month ORDER BY year, month;


-- =====================================================
-- =====================================================
-- 7. PRODUCT ANALYSIS
-- =====================================================

-- >>> यहाँ हाल्ने (सबै प्रडक्टहरूको कुल सेल्स र नाफा हेर्नका लागि) <<<
SELECT product_name, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit 
FROM amazon_sales 
GROUP BY product_name;

-- TOP 10 SELLING PRODUCTS
SELECT product_name, ROUND(SUM(sales),2) AS total_sales 
FROM amazon_sales 
GROUP BY product_name 
ORDER BY total_sales DESC LIMIT 10;

-- TOP 10 MOST PROFITABLE PRODUCTS
SELECT product_name, ROUND(SUM(profit),2) AS total_profit 
FROM amazon_sales 
GROUP BY product_name 
ORDER BY total_profit DESC LIMIT 10;

-- LEAST PROFITABLE PRODUCTS
SELECT product_name, ROUND(SUM(profit),2) AS total_profit 
FROM amazon_sales 
GROUP BY product_name 
ORDER BY total_profit ASC LIMIT 10;

-- CATEGORY WISE SALES
SELECT category, ROUND(SUM(sales),2) AS total_sales 
FROM amazon_sales 
GROUP BY category 
ORDER BY total_sales DESC;

-- SUB CATEGORY ANALYSIS
SELECT sub_category, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit 
FROM amazon_sales 
GROUP BY sub_category 
ORDER BY total_sales DESC;

-- =====================================================
-- 8. CUSTOMER ANALYSIS
-- =====================================================

-- TOP CUSTOMERS
SELECT customer_name, ROUND(SUM(sales),2) AS revenue FROM amazon_sales GROUP BY customer_name ORDER BY revenue DESC LIMIT 10;

-- REPEAT CUSTOMERS
SELECT customer_name, COUNT(order_id) AS total_orders FROM amazon_sales GROUP BY customer_name HAVING total_orders > 1 ORDER BY total_orders DESC;

-- HIGH VALUE CUSTOMERS
SELECT customer_name, ROUND(SUM(sales),2) AS total_spending FROM amazon_sales GROUP BY customer_name HAVING total_spending > 5000 ORDER BY total_spending DESC;


-- =====================================================
-- 9. REGIONAL ANALYSIS
-- =====================================================

-- COUNTRY WISE SALES
SELECT country, ROUND(SUM(sales),2) AS total_sales FROM amazon_sales GROUP BY country ORDER BY total_sales DESC;

-- CITY WISE PROFIT
SELECT city, ROUND(SUM(profit),2) AS total_profit FROM amazon_sales GROUP BY city ORDER BY total_profit DESC;

-- LOSS MAKING REGIONS
SELECT region, ROUND(SUM(profit),2) AS total_loss FROM amazon_sales GROUP BY region HAVING total_loss < 0 ORDER BY total_loss ASC;


-- =====================================================
-- 10. SHIPPING ANALYSIS
-- =====================================================

-- DELIVERY TIME ANALYSIS
SELECT ship_mode, AVG(DATEDIFF(ship_date, order_date)) AS avg_delivery_days FROM amazon_sales GROUP BY ship_mode;

-- SHIPPING PERFORMANCE
SELECT ship_mode, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit FROM amazon_sales GROUP BY ship_mode ORDER BY total_sales DESC;


-- =====================================================
-- 11. DISCOUNT ANALYSIS
-- =====================================================

-- DISCOUNT IMPACT ON PROFIT
SELECT discount, ROUND(AVG(profit),2) AS avg_profit FROM amazon_sales GROUP BY discount ORDER BY discount;

-- HIGH DISCOUNT LOSS DETECTION
SELECT * FROM amazon_sales WHERE discount > 0.5 AND profit < 0;


-- =====================================================
-- 12. PROFIT MARGIN ANALYSIS
-- =====================================================
SELECT product_name, sales, profit, ROUND( (profit / sales) * 100, 2 ) AS profit_margin_percentage FROM amazon_sales;


-- =====================================================
-- 13. ADVANCED SQL
-- =====================================================

-- CTE (Common Table Expression)
WITH top_products AS (
    SELECT product_name, SUM(sales) AS total_sales FROM amazon_sales GROUP BY product_name
)
SELECT * FROM top_products WHERE total_sales > 5000;

-- WINDOW FUNCTION: RANK()
SELECT category, product_name, sales, RANK() OVER( PARTITION BY category ORDER BY sales DESC ) AS product_rank FROM amazon_sales;

-- WINDOW FUNCTION: DENSE_RANK()
SELECT category, product_name, sales, DENSE_RANK() OVER( PARTITION BY category ORDER BY sales DESC ) AS dense_rank_num FROM amazon_sales;

-- WINDOW FUNCTION: ROW_NUMBER()
SELECT customer_name, sales, ROW_NUMBER() OVER( ORDER BY sales DESC ) AS row_num FROM amazon_sales;

-- CASE WHEN (Conditional Logic)
SELECT product_name, profit, CASE WHEN profit > 500 THEN 'High Profit' WHEN profit > 0 THEN 'Medium Profit' ELSE 'Loss' END AS profit_status FROM amazon_sales;

-- SUBQUERY
SELECT * FROM amazon_sales WHERE sales > ( SELECT AVG(sales) FROM amazon_sales );


-- =====================================================
-- 14. CREATE VIEW
-- =====================================================
DROP VIEW IF EXISTS sales_summary;

CREATE VIEW sales_summary AS 
SELECT category, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit FROM amazon_sales GROUP BY category;

-- Query the view to see the output
SELECT * FROM sales_summary;


-- =====================================================
-- 15. STORED PROCEDURE
-- =====================================================
DROP PROCEDURE IF EXISTS GetTopCustomers;

DELIMITER //
CREATE PROCEDURE GetTopCustomers()
BEGIN
    SELECT customer_name, ROUND(SUM(sales),2) AS revenue FROM amazon_sales GROUP BY customer_name ORDER BY revenue DESC LIMIT 10;
END //
DELIMITER ;

-- Execute Stored Procedure
CALL GetTopCustomers();


-- =====================================================
-- 16. INDEX CREATION
-- =====================================================
CREATE INDEX idx_customer_name ON amazon_sales(customer_name);
CREATE INDEX idx_region ON amazon_sales(region);
CREATE INDEX idx_category ON amazon_sales(category);


-- =====================================================
-- 17. BUSINESS INSIGHTS QUERIES
-- =====================================================

-- HIGH REVENUE BUT LOW PROFIT PRODUCTS
SELECT product_name, ROUND(SUM(sales),2) AS total_sales, ROUND(SUM(profit),2) AS total_profit FROM amazon_sales GROUP BY product_name HAVING total_sales > 5000 AND total_profit < 500 ORDER BY total_sales DESC;

-- BEST PERFORMING CATEGORY
SELECT category, ROUND(SUM(profit),2) AS total_profit FROM amazon_sales GROUP BY category ORDER BY total_profit DESC LIMIT 1;


-- =====================================================
-- 18. FINAL SUMMARY
-- =====================================================

-- TOTAL BUSINESS PERFORMANCE SUMMARY
SELECT 
    ROUND(SUM(sales),2) AS overall_sales, 
    ROUND(SUM(profit),2) AS overall_profit, 
    COUNT(DISTINCT customer_name) AS total_customers, 
    COUNT(DISTINCT order_id) AS total_orders, 
    SUM(quantity) AS total_quantity 
FROM amazon_sales;

-- =====================================================
-- END OF PROJECT
-- =====================================================