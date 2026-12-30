-- =====================================================
-- Week 3 | Task 23: SQL Reports Using Multiple Tables
-- Database: retail_sales (customers, products, orders)
-- Run Task_23_Database_Structure.sql and your data first.
-- =====================================================
USE retail_sales;

-- Report 1: Order details (JOIN customers, orders, products)
SELECT o.order_id, o.order_date, c.customer_name, c.city,
       p.product_name, p.category, o.quantity, o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
ORDER BY o.order_id;

-- Report 2: Total spending by each customer
SELECT c.customer_id, c.customer_name, c.city,
       COUNT(o.order_id) AS total_orders,
       SUM(o.quantity) AS items_bought,
       SUM(o.total_amount) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spending DESC;

-- Report 3: Best-selling products by quantity
SELECT p.product_name, p.category,
       SUM(o.quantity) AS total_quantity_sold,
       SUM(o.total_amount) AS total_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_quantity_sold DESC, total_sales DESC;

-- Report 4: Top 5 products by sales value
SELECT p.product_name, SUM(o.total_amount) AS total_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 5;

-- Report 5: Category performance
SELECT p.category,
       COUNT(o.order_id) AS total_orders,
       SUM(o.quantity) AS total_quantity,
       SUM(o.total_amount) AS total_sales,
       ROUND(AVG(o.total_amount), 2) AS average_order_value
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- Report 6 (SUBQUERY): Which customers spent more than the average customer?
SELECT c.customer_id, c.customer_name,
       SUM(o.total_amount) AS total_spending
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(total_amount) AS customer_total
        FROM orders
        GROUP BY customer_id
    ) AS spending
)
ORDER BY total_spending DESC;

-- Report 7: Data quality check - repeated customer records
SELECT customer_name, email, COUNT(*) AS times_entered
FROM customers
GROUP BY customer_name, email
HAVING COUNT(*) > 1
ORDER BY customer_name;

-- Report 8: Data quality check - orders entered more than once
SELECT customer_id, product_id, order_date, quantity, total_amount,
       COUNT(*) AS times_entered
FROM orders
GROUP BY customer_id, product_id, order_date, quantity, total_amount
HAVING COUNT(*) > 1
ORDER BY order_date;
