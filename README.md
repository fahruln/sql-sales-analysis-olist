# 📌 Introduction

This project analyzes the sales performance of the Olist e-commerce platform using SQL (PostgreSQL) and Tableau. The objective is to demonstrate an end-to-end data pipeline: from querying raw transactional data to creating an interactive dashboard that translates complex datasets into actionable business insights.

While the core analysis is built on SQL, the results are visualized in a separate Tableau dashboard to provide a clear narrative of the business's health and growth opportunities.

# 🗂️ Background

The dataset contains transactional data from the Olist e-commerce marketplace in Brazil, spanning January 2017 to August 2018. It consists of 9 relational tables, including customers, orders, products, and geographic information.

To ensure analytical accuracy and avoid partial-month bias, the scope of this project is limited to:

- Completed (delivered) orders only.
- Full months of data to ensure consistent trend comparisons.

# 🧠 Business Questions

The analysis addresses the following strategic questions:

1. How has order volume evolved over time?
2. What is the pattern of revenue growth?
3. How does average order value behave over time?
4. Which product categories drive revenue?
5. How diversified is the revenue mix by category?
6. Which states contribute the most to revenue?

# 🛠️ Tools

- **SQL (PostgreSQL):** Used for data cleaning, joining multiple tables, and complex aggregations.
- **Tableau:** Used for data storytelling and building interactive KPIs and trend visualizations.
- **Visual Studio Code:** Primary IDE for database management and SQL scripting.
- **Git & GitHub:** Version control and portfolio hosting.

# The Analysis

Each section of the analysis is designed to answer a specific business question using SQL

### 1. Monthly Order Trend

Analyzing the growth of order volume to identify the business lifecycle stage.

```sql
SELECT TO_CHAR(DATE_TRUNC('month', order_purchase_timestamp), 'YYYY-MM') AS order_month,
       COUNT(order_id) AS total_orders
FROM orders
WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
GROUP BY order_month
ORDER BY order_month;
```

![Monthly Orders Trend](visualization/monthly_orders.png)
**Insight & Recommendation :**

- Orders grew rapidly throughout 2017 and stabilized in 2018 (~6,000–7,000 orders/month)
- The business has entered a mature phase
- Focus should shift from acquisition to customer retention and repeat purchase strategies

### 2. Monthly Revenue Trend

Identifying revenue peaks and seasonal patterns.

```sql
SELECT TO_CHAR(DATE_TRUNC('month', o.order_purchase_timestamp), 'YYYY-MM') AS order_month,
       SUM(oi.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
GROUP BY order_month
ORDER BY order_month
```

![Monthly Revenue Trend](visualization/monthly_revenue.png)
**Insight & Recommendation :**

- Revenue remains strong even as order growth stabilizes
- Q4 peaks highlight seasonal demand
- Inventory and marketing spend should be scaled ahead of peak periods

### 3. Monthly Average Order Value

Evaluating whether growth is driven by more orders or higher spending per order.

```sql
SELECT TO_CHAR(DATE_TRUNC('month', o.order_purchase_timestamp), 'YYYY-MM') AS order_month,
       COUNT(DISTINCT o.order_id) AS total_orders,
       SUM(oi.price) AS total_revenue,
       ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_purchase_timestamp >= '2017-01-01'
  AND o.order_purchase_timestamp < '2018-09-01'
GROUP BY 1
ORDER BY 1;
```

![Monthly AOV Trend](visualization/monthly_aov.png)
**Insight & Recommendation :**

- AOV remains relatively stable over time
- Revenue growth is volume-driven rather than value-driven
- Opportunities exist for bundling, cross-sell, and upsell strategies

### 4. Top Product Categories by Revenue

Visualizing the market concentration across different product segments.

```sql
SELECT ct.product_category_name_english AS category,
       ROUND(SUM(oi.price), 2) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
LEFT JOIN category_translation ct ON p.product_category_name = ct.product_category_name
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 10;
```

![Top Product Categories by Revenue](visualization/revenue_category.png)
**Key Results :**

- Health & Beauty: **~1.26M**
- Watches & Gifts: **~1.21M**
- Bed, Bath & Table: **~1.04M**

**Insight & Recommendation :**

- Revenue is driven by lifestyle-oriented categories
- Marketing investments should prioritize these segments while maintaining diversification

### 5. Revenue Share (%) Per Category

Identifying geographical strongholds.

```sql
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
```

![Revenue Share Per Category](visualization/revenue_share_category.png)
**Key Results :**

- Top 3 categories (Health & Beauty, Watches & Gifts, and Sports & Leisure) each contribute more than 10% to total revenue.
- Revenue is led by Health & Beauty at 14.85%.

**Insight & Recommendation :**

- Revenue is well diversified
- The business is resilient to category-specific downturns

### 6. Top states by revenue

```sql
SELECT
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS total_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
GROUP BY c.customer_state
ORDER BY total_revenue DESC
LIMIT 10;
```

![Top States by Revenue](visualization/revenue_state.png)
**Key Results :**

- São Paulo (SP): **~5.2M** revenue
- Followed by RJ and MG with significantly lower contributions

**Insight & Recommendation :**

- Revenue is geographically concentrated
- Operational and logistics improvements in SP yield outsized returns
- Secondary states represent expansion opportunitie

# 📚 What I Learned

Through this project, I strengthened my ability to:

- **Advanced SQL:** Writing optimized queries using CTEs, Window Functions, and complex Joins to clean and transform data.
- **Data Storytelling:** Translating SQL outputs into visual narratives using Tableau to answer real-world business questions.
- **Analytical Thinking:** Identifying business maturity, seasonality, and geographical trends from raw transactional logs.
- **Portfolio Management:** Organizing a professional data project with clear documentation and modular file structures.

# 🎯 Conclusions

This project showcases the transition of Olist from a rapid growth phase to a stable, revenue-consistent marketplace. By leveraging **SQL for analysis** and **Tableau for visualization**, we've identified that while the business is resilient due to its diversified category mix, there are significant opportunities in **geographical expansion** and **AOV optimization**.
