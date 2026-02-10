/*
Question: How diversified is the revenue mix by category?
- identify revenue share (%) per category for top 10 categories
*/

WITH category_revenue AS (
    SELECT 
        ct.product_category_name_english AS category,
        ROUND(SUM(oi.price), 2) AS total_revenue
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
    GROUP BY category
),
total AS (
    SELECT SUM(total_revenue) AS grand_total
    FROM category_revenue
)
SELECT 
    cr.category,
    ROUND(cr.total_revenue, 2) AS total_revenue,
    ROUND(cr.total_revenue / t.grand_total * 100, 2) AS revenue_share_percentage  
FROM category_revenue cr
CROSS JOIN total t
ORDER BY cr.total_revenue DESC
LIMIT 10;

/*
Here's the breakdown of the top 10 product categories by revenue share:
- No category exceeds 10% of total revenue
- Top 10 categories contribute ~62% of revenue
- Revenue is well diversified
- The business is resilient to category-specific downturns
*/