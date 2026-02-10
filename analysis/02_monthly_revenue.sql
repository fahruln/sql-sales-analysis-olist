/*
Question: What is the pattern of revenue growth?
- Monthly revenue from Jan 2017 to Aug 2018
- Exclude partial months to ensure accurate trend analysis
*/

SELECT 
    TO_CHAR(DATE_TRUNC('month', o.order_purchase_timestamp), 'YYYY-MM') AS order_month,
    SUM(oi.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_purchase_timestamp >= '2017-01-01' 
  AND o.order_purchase_timestamp < '2018-09-01'
GROUP BY 1
ORDER BY 1;

/*
Here's the breakdown of the monthly revenue growth pattern:
- Revenue remains strong even as order growth stabilizes
- Q4 peaks highlight seasonal demand
- Inventory and marketing spend should be scaled ahead of peak periods
*/