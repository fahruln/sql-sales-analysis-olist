/*
Question: How has order volume evolved over time?
- monthly order counts from Jan 2017 to Aug 2018
- exclude partial months to ensure accurate trend analysis
*/

SELECT
    TO_CHAR(DATE_TRUNC('month', order_purchase_timestamp), 'YYYY-MM') AS order_month,
    COUNT(order_id) AS total_orders
FROM orders
WHERE 
    order_purchase_timestamp >= '2017-01-01' 
    AND order_purchase_timestamp < '2018-09-01'
GROUP BY 1
ORDER BY 1;

/*
Here's the breakdown of the monthly trends:
- Orders grew rapidly throughout 2017 and stabilized in 2018 (~6,000–7,000 orders/month)
- The business has entered a mature phase
- Focus should shift from acquisition to customer retention and repeat purchase strategies
*/