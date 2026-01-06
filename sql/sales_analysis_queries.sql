CREATE DATABASE sales_analysis;
USE sales_analysis;

CREATE TABLE sales (
    order_id VARCHAR(50),
    order_date DATE,
    region VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    profit DECIMAL(10,2),
    year INT,
    month INT
);

ALTER TABLE sales 
ADD COLUMN customer_id VARCHAR(100) NULL DEFAULT NULL AFTER order_id;

-- Monthly Revenue Trend
SELECT year, month, SUM(sales) AS total_revenue
FROM sales
GROUP BY year, month
ORDER BY year, month;

-- Top 10 Products by Revenue
SELECT product_name, SUM(sales) AS revenue
FROM sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

-- Regional Performance
SELECT region, 
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM sales
GROUP BY region;

-- Low Profit Products
SELECT product_name, AVG(profit) AS avg_profit
FROM sales
GROUP BY product_name
HAVING avg_profit < 0;

-- Month-over-Month (MoM) Revenue Growth
WITH monthly_sales AS (
    SELECT
        year,
        month,
        SUM(sales) AS revenue
    FROM sales
    GROUP BY year, month
)
SELECT
    year,
    month,
    revenue,
    revenue - LAG(revenue) OVER (ORDER BY year, month) AS revenue_change,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY year, month)) 
        / LAG(revenue) OVER (ORDER BY year, month) * 100,
        2
    ) AS mom_growth_percent
FROM monthly_sales;

-- Running Total of Revenue (Cumulative Sales)
SELECT
    year,
    month,
    SUM(sales) AS monthly_revenue,
    SUM(SUM(sales)) OVER (ORDER BY year, month) AS cumulative_revenue
FROM sales
GROUP BY year, month;

-- Top Product per Category
WITH product_sales AS (
    SELECT
        category,
        product_name,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY category, product_name
),
ranked_products AS (
    SELECT *,
           RANK() OVER (PARTITION BY category ORDER BY total_sales DESC) AS rnk
    FROM product_sales
)
SELECT category, product_name, total_sales
FROM ranked_products
WHERE rnk = 1;

-- Revenue Contribution % by Region
SELECT
    region,
    SUM(sales) AS region_sales,
    ROUND(
        SUM(sales) / (SELECT SUM(sales) FROM sales) * 100,
        2
    ) AS revenue_percentage
FROM sales
GROUP BY region
ORDER BY revenue_percentage DESC;

-- High-Value Customers (Pareto Analysis – 80/20 Rule)
WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(sales) AS total_sales
    FROM sales
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT *,
           SUM(total_sales) OVER (ORDER BY total_sales DESC) AS running_sales,
           SUM(total_sales) OVER () AS overall_sales
    FROM customer_sales
)
SELECT customer_id, total_sales
FROM ranked_customers
WHERE running_sales <= overall_sales * 0.8;

-- Identify Loss-Making Categories
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(SUM(profit) / SUM(sales), 2) AS profit_margin
FROM sales
GROUP BY category
HAVING profit_margin < 0;

-- Sales Volatility by Month
SELECT
    month,
    ROUND(STDDEV(sales), 2) AS sales_volatility
FROM sales
GROUP BY month
ORDER BY sales_volatility DESC;

-- Repeat vs One-Time Customers
WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count
    FROM sales
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-Time'
        ELSE 'Repeat'
    END AS customer_type,
    COUNT(*) AS customers
FROM customer_orders
GROUP BY customer_type;

-- Best Month per Year
WITH monthly_revenue AS (
    SELECT
        year,
        month,
        SUM(sales) AS revenue
    FROM sales
    GROUP BY year, month
),
ranked_months AS (
    SELECT *,
           RANK() OVER (PARTITION BY year ORDER BY revenue DESC) AS rnk
    FROM monthly_revenue
)
SELECT year, month, revenue
FROM ranked_months
WHERE rnk = 1;




