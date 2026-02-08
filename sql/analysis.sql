-- check available date range in orders table
SELECT 
    MIN(order_purchase_timestamp) AS first_order_date,
    MAX(order_purchase_timestamp) AS last_order_date
FROM orders

--monthly order trend
SELECT TO_CHAR(DATE_TRUNC('month', order_purchase_timestamp), 'YYYY-MM') AS order_month,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_month
ORDER BY order_month;