/*
Question: Which states contribute the most to revenue?
- Top 10 states by total revenue from Jan 2017 to Aug 2018
- Exclude partial months to ensure accurate trend analysis
*/

SELECT 
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE 
    order_purchase_timestamp >= '2017-01-01'
    AND order_purchase_timestamp < '2018-09-01'
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;

/*
Here's the breakdown of the monthly average order value (AOV) trend:
- Revenue is highly concentrated in São Paulo (SP), followed by RJ and MG.
- São Paulo alone contributes significantly more revenue than any other state.
- This suggests that improvements in logistics and customer experience in SP could have an outsized impact on overall performance.
*/