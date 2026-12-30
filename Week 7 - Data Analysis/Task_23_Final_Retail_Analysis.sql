-- =====================================================
-- Task 23: Retail Database Analysis (Final Project, Week 7)
-- Database: retail_sales (MySQL 8.0 or newer)
-- Sections: A Relationships, B Customer spending, C Repeat customers,
--           D Top customers and products, E Monthly sales
-- =====================================================
USE retail_sales;

-- ================= A. TABLE RELATIONSHIPS =================

-- A1: Foreign keys defined on the orders table (empty result = none defined)
SELECT TABLE_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'retail_sales' AND REFERENCED_TABLE_NAME IS NOT NULL;

-- orders that point to a missing customer or product (expected 0)
SELECT COUNT(*) AS broken_orders
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN products p ON o.product_id = p.product_id
WHERE c.customer_id IS NULL OR p.product_id IS NULL;

-- the customer totals must add up to the orders table total
SELECT (SELECT SUM(total_amount) FROM orders) AS orders_total,
       (SELECT SUM(t.total_spent)
          FROM (SELECT SUM(o.total_amount) AS total_spent
                FROM customers c JOIN orders o ON c.customer_id = o.customer_id
                GROUP BY c.customer_id) AS t) AS customer_total;

-- ================= B. CUSTOMER SPENDING =================

-- Total spending per customer (LEFT JOIN + COALESCE)
SELECT c.customer_id, c.customer_name, c.city,
       COUNT(o.order_id) AS total_orders,
       COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spent DESC, c.customer_id;

-- Customers who spent more than the average buying customer (subquery)
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) > (
    SELECT AVG(customer_total)
    FROM (SELECT SUM(total_amount) AS customer_total
          FROM orders GROUP BY customer_id) AS totals)
ORDER BY total_spent DESC;

-- ================= C. REPEAT CUSTOMERS =================

-- Repeat customers (more than one order)
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_spent DESC;

-- C2: Share of buying customers who ordered more than once
SELECT COUNT(*) AS buying_customers,
       SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
       ROUND(SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS repeat_percent
FROM (SELECT customer_id, COUNT(*) AS order_count FROM orders GROUP BY customer_id) AS t;

-- ================= D. TOP CUSTOMERS AND PRODUCTS =================

-- Top five customers with their share of all sales (subquery)
SELECT c.customer_id, c.customer_name, SUM(o.total_amount) AS total_spent,
       ROUND(SUM(o.total_amount) * 100.0 / (SELECT SUM(total_amount) FROM orders), 2) AS share_percent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC
LIMIT 5;

-- Sales by product
SELECT p.product_name, SUM(o.quantity) AS units_sold, SUM(o.total_amount) AS total_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- ================= E. MONTHLY SALES =================

-- Monthly sales compared with the previous month
-- Needs a date column in orders. Change order_date if your column has another name.
WITH monthly AS (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
           COUNT(order_id) AS total_orders,
           SUM(total_amount) AS total_sales
    FROM orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
)
SELECT sales_month, total_orders, total_sales,
       total_sales - LAG(total_sales) OVER (ORDER BY sales_month) AS change_from_previous
FROM monthly
ORDER BY sales_month;
