# 📌 Introduction

This project analyzes the sales performance of the Olist e-commerce platform using SQL and PostgreSQL.
The objective is to demonstrate how analytical SQL can be used to answer real business questions and translate raw transactional data into actionable business insights.

This repository focuses exclusively on SQL-based analysis.
The aggregated outputs from these queries are later used as data sources for a separate Tableau dashboard project.

# 🗂️ Background

The dataset contains transactional data from the Olist e-commerce marketplace, spanning January 2017 to August 2018.
It consists of 9 relational tables, including customers, orders, products, order items, and geographic information.

To ensure analytical accuracy:

- Only completed orders are analyzed
- Only full months are included to avoid partial-month bias

# 🧠 Business Questions

The analysis addresses the following questions :

1. How has order volume evolved over time?
2. What is the pattern of revenue growth?
3. How does average order value behave over time?
4. Which product categories drive revenue?
5. How diversified is the revenue mix by category?
6. Which states contribute the most to revenue?

# 🛠️ Tools

To perform a comprehensive analysis of the Olist e-commerce ecosystem, I harnessed the power of several key tools:

- **SQL:** The backbone of my analysis, allowing me to query the database and unearth critical insights.
- **PostgreSQL:** The chosen database management system, ideal for handling large-scale transactional e-commerce data.
- **Visual Studio Code:** My go-to for database management and executing SQL queries.
- **Git & GitHub:** Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.

# The Analysis

Each section of the analysis is designed to answer a specific business question using SQL

### 1. Monthly Order Trend

```sql
SELECT TO_CHAR(DATE_TRUNC('month', order_purchase_timestamp), 'YYYY-MM') AS order_month,
       COUNT(order_id) AS total_orders
FROM orders
WHERE order_purchase_timestamp >= '2017-01-01'
  AND order_purchase_timestamp < '2018-09-01'
GROUP BY order_month
ORDER BY order_month;
```

**Insight & Recommendation :**

- Orders grew rapidly throughout 2017 and stabilized in 2018 (~6,000–7,000 orders/month)
- The business has entered a mature phase
- Focus should shift from acquisition to customer retention and repeat purchase strategies

### 2. Monthly Revenue Trend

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

**Insight & Recommendation :**

- Revenue remains strong even as order growth stabilizes
- Q4 peaks highlight seasonal demand
- Inventory and marketing spend should be scaled ahead of peak periods

### 3. Monthly Average Order Value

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

**Insight & Recommendation :**

- AOV remains relatively stable over time
- Revenue growth is volume-driven rather than value-driven
- Opportunities exist for bundling, cross-sell, and upsell strategies

### 4. Top Product Categories by Revenue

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

**Key Results :**

- Health & Beauty: **~1.26M**
- Watches & Gifts: **~1.21M**
- Bed, Bath & Table: **~1.04M**

**Insight & Recommendation :**

- Revenue is driven by lifestyle-oriented categories
- Marketing investments should prioritize these segments while maintaining diversification

### 5. Revenue Share (%) Per Category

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

**Key Results :**

- No category exceeds **10%** of total revenue
- Top 10 categories contribute **~62%** of revenue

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

**Key Results :**

- São Paulo (SP): **~5.2M** revenue
- Followed by RJ and MG with significantly lower contributions

**Insight & Recommendation :**

- Revenue is geographically concentrated
- Operational and logistics improvements in SP yield outsized returns
- Secondary states represent expansion opportunitie

# 📚 What I Learned

Through this project, I strengthened my ability to:

- Write analytical SQL queries using joins, CTEs, and aggregations
- Perform time-series analysis using DATE_TRUNC
- Translate raw data into actionable business insights
- Structure a data analysis project suitable for a professional portfolio

# 🎯 Conclusions

This analysis highlights Olist’s transition from a high-growth phase to a stable, revenue-consistent phase, supported by a diversified product portfolio and geographically concentrated demand.
The findings can inform decisions related to marketing focus, logistics optimization, and regional expansion strategy.
