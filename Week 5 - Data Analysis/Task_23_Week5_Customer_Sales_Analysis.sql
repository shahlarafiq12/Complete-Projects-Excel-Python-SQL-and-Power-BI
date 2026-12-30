-- =====================================================
-- Week 5 | Task 23: Customer Sales Analysis Using SQL
-- Database: retail_sales (MySQL 8.0 or newer)
-- Continues the Week 4 customers / orders / products tables
-- =====================================================
USE retail_sales;

-- Query 1: Total spending of every customer (customers with no orders show 0)
SELECT c.customer_id, c.customer_name, c.city,
       COUNT(o.order_id) AS total_orders,
       COALESCE(SUM(o.total_amount), 0) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spent DESC, c.customer_id;

-- Query 2: Customers who placed more than one order (HAVING)
SELECT c.customer_id, c.customer_name,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_spent DESC;

-- Query 3: Top five customers by spending
SELECT c.customer_id, c.customer_name, c.city,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spent DESC
LIMIT 5;

-- Query 4: High-value customers (total spending of 50,000 or more)
SELECT c.customer_id, c.customer_name,
       SUM(o.total_amount) AS total_spent,
       ROUND(AVG(o.total_amount), 2) AS average_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) >= 50000
ORDER BY total_spent DESC;

-- Query 5: Cities with more than one buying customer
SELECT c.city,
       COUNT(DISTINCT c.customer_id) AS buying_customers,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_sales
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING COUNT(DISTINCT c.customer_id) > 1
ORDER BY total_sales DESC;

-- Query 6: Which products bring the most money
SELECT p.product_name,
       COUNT(DISTINCT o.customer_id) AS buyers,
       SUM(o.quantity) AS units_sold,
       SUM(o.total_amount) AS total_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- Query 7: Customers who have never ordered, counted by city
SELECT c.city, COUNT(*) AS customers_without_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL
GROUP BY c.city
ORDER BY customers_without_orders DESC, c.city;

-- Query 8: Data quality check - same name and city entered more than once
SELECT customer_name, city,
       COUNT(*) AS records,
       MIN(customer_id) AS first_id,
       MAX(customer_id) AS last_id
FROM customers
GROUP BY customer_name, city
HAVING COUNT(*) > 1
ORDER BY first_id;
