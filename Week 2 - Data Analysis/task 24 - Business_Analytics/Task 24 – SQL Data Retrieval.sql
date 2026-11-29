USE retail_business_analytics;

SELECT
    o.order_id,
    o.order_date,
    o.customer_id,
    c.customer_name,
    c.segment,
    o.region,
    o.city,
    p.product_name,
    p.category,
    p.sub_category,
    od.sales,
    od.quantity,
    od.discount,
    od.profit
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id;