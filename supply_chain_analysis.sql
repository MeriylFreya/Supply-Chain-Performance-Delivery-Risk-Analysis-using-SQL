-- =====================================================
-- Supply Chain Performance & Delivery Risk Analysis
-- =====================================================

-- =====================================================
-- BASIC BUSINESS KPIs
-- =====================================================

-- Total Revenue
SELECT ROUND(SUM(sales),2) AS total_revenue
FROM supply_chain;

-- Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain;

-- Late Delivery Percentage
SELECT ROUND(AVG(late_delivery_risk) * 100,2) AS late_delivery_pct
FROM supply_chain;

-- =====================================================
-- SALES ANALYSIS
-- =====================================================

-- Top 10 Categories by Revenue
SELECT category_name,
ROUND(SUM(sales),2) AS revenue
FROM supply_chain
GROUP BY category_name
ORDER BY revenue DESC
LIMIT 10;

-- Revenue by Market
SELECT market,
ROUND(SUM(sales),2) AS revenue
FROM supply_chain
GROUP BY market
ORDER BY revenue DESC;

-- Top 10 Countries by Revenue
SELECT order_country,
ROUND(SUM(sales),2) AS revenue
FROM supply_chain
GROUP BY order_country
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 Products by Revenue
SELECT product_name,
ROUND(SUM(sales),2) AS revenue
FROM supply_chain
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- =====================================================
-- PROFITABILITY ANALYSIS
-- =====================================================

-- Top 10 Categories by Profit
SELECT category_name,
ROUND(SUM(order_profit_per_order),2) AS profit
FROM supply_chain
GROUP BY category_name
ORDER BY profit DESC
LIMIT 10;

-- Customer Segment Profitability
SELECT customer_segment,
ROUND(SUM(order_profit_per_order),2) AS profit
FROM supply_chain
GROUP BY customer_segment
ORDER BY profit DESC;

-- Revenue by Customer Segment
SELECT customer_segment,
ROUND(SUM(sales),2) AS revenue
FROM supply_chain
GROUP BY customer_segment
ORDER BY revenue DESC;

-- =====================================================
-- LOGISTICS / DELIVERY ANALYSIS
-- =====================================================

-- Shipping Mode Performance
SELECT shipping_mode,
ROUND(AVG(days_shipping_real),2) AS avg_shipping_days,
ROUND(AVG(late_delivery_risk) * 100,2) AS late_delivery_pct
FROM supply_chain
GROUP BY shipping_mode;

-- Average Delay Gap by Shipping Mode
SELECT shipping_mode,
ROUND(AVG(days_shipping_real - days_shipping_scheduled),2) AS avg_delay_gap
FROM supply_chain
GROUP BY shipping_mode;

-- Top 10 Regions with Highest Late Delivery Risk
SELECT order_region,
ROUND(AVG(late_delivery_risk) * 100,2) AS late_delivery_pct
FROM supply_chain
GROUP BY order_region
ORDER BY late_delivery_pct DESC
LIMIT 10;

-- Delivery Status Breakdown
SELECT delivery_status,
COUNT(*) AS total_orders
FROM supply_chain
GROUP BY delivery_status
ORDER BY total_orders DESC;

-- =====================================================
-- OPTIONAL DATE ANALYSIS
-- (Use if order_date parses correctly)
-- =====================================================

-- Monthly Revenue Trend
SELECT DATE_FORMAT(
STR_TO_DATE(order_date,'%m/%d/%Y %H:%i'),
'%Y-%m'
) AS month,
ROUND(SUM(sales),2) AS revenue
FROM supply_chain
GROUP BY month
ORDER BY month;

-- =====================================================
-- DATA QUALITY CHECKS
-- =====================================================

-- Row Count
SELECT COUNT(*) AS total_rows
FROM supply_chain;

-- Preview Data
SELECT *
FROM supply_chain
LIMIT 10;