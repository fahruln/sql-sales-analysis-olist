/*
Question: How does average order value behave over time?
- Monthly average order value (AOV) from Jan 2017 to Aug 2018
- Exclude partial months to ensure accurate trend analysis
*/

SELECT 
    TO_CHAR(DATE_TRUNC('month', o.order_purchase_timestamp), 'YYYY-MM') AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price) AS total_revenue,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_purchase_timestamp >= '2017-01-01' 
  AND o.order_purchase_timestamp < '2018-09-01'
GROUP BY 1
ORDER BY 1;

/*
Here's the breakdown of the monthly average order value (AOV) trend:
- AOV remains relatively stable over time
- Revenue growth is volume-driven rather than value-driven
- Opportunities exist for bundling, cross-sell, and upsell strategies
*/