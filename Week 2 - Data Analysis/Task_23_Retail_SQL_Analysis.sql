USE retail_sales;

-- 1. Display all customers
SELECT * FROM customers;

-- 2. Filter orders
SELECT *
FROM orders
WHERE quantity >= 2;

-- 3. Sort orders
SELECT *
FROM orders
ORDER BY quantity DESC;

-- 4. Join customers, orders and products
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    o.order_date,
    o.quantity,
    o.total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- 5. Product-wise sales performance
SELECT
    p.product_name,
    SUM(o.quantity) AS total_quantity_sold,
    SUM(o.total_amount) AS total_sales
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name;

-- 6. Total sales analysis
SELECT
    COUNT(order_id) AS total_orders,
    SUM(total_amount) AS total_sales,
    AVG(total_amount) AS average_order_value
FROM orders;