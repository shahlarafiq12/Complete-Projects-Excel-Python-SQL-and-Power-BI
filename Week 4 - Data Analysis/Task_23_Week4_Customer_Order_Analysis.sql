-- =====================================================
-- Week 4 | Task 23: Customer and Order Performance
-- Database: retail_sales (MySQL 8.0 or newer for CTEs)
-- =====================================================
USE retail_sales;

-- Report 1: Number of orders placed by each customer
-- (LEFT JOIN keeps customers who have no orders)
SELECT c.customer_id, c.customer_name, c.city,
       COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_orders DESC, c.customer_id;

-- Report 2: Total amount spent by each customer
SELECT c.customer_id, c.customer_name,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent,
       ROUND(AVG(o.total_amount), 2) AS average_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- Report 3: Top 5 customers by spending
SELECT c.customer_id, c.customer_name, c.city,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spent DESC
LIMIT 5;

-- Report 4 (CTE): Customer spending level and share of total sales
WITH customer_totals AS (
    SELECT c.customer_id, c.customer_name,
           SUM(o.total_amount) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
),
overall AS (
    SELECT SUM(total_spent) AS all_sales,
           AVG(total_spent) AS average_spent
    FROM customer_totals
)
SELECT t.customer_name, t.total_spent,
       ROUND(t.total_spent * 100.0 / v.all_sales, 2) AS sales_share_percent,
       CASE WHEN t.total_spent > v.average_spent
            THEN 'Above Average' ELSE 'Below Average' END AS spending_level
FROM customer_totals t
CROSS JOIN overall v
ORDER BY t.total_spent DESC;

-- Report 5: Customer performance by city
SELECT c.city,
       COUNT(DISTINCT c.customer_id) AS buying_customers,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_sales
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
ORDER BY total_sales DESC;

-- Report 6: What each customer bought
SELECT c.customer_name, p.product_name,
       SUM(o.quantity) AS quantity, SUM(o.total_amount) AS amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_name, p.product_name
ORDER BY c.customer_name;
