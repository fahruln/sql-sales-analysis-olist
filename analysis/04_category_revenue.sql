/*
Question: Which product categories drive revenue?
- Identify top 10 product categories by total revenue
*/

SELECT 
    ct.product_category_name_english AS category,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;

/*
Here's the breakdown of the top 10 product categories by revenue:
- Revenue is driven by lifestyle-oriented categories
- Marketing investments should prioritize these segments while maintaining diversification
*/
