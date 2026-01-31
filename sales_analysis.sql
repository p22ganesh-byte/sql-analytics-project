-- Sales Analytics Queries
-- Author: Ganesh Goud Pothula

-- 1. Total revenue by country
SELECT 
    country,
    SUM(revenue) AS total_revenue
FROM customers
GROUP BY country
ORDER BY total_revenue DESC;


-- 2. Top 5 customers by revenue
SELECT 
    customer_id,
    name,
    SUM(revenue) AS total_spent
FROM customers
GROUP BY customer_id, name
ORDER BY total_spent DESC
LIMIT 5;


-- 3. Monthly revenue trend
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(revenue) AS monthly_revenue
FROM orders
GROUP BY month
ORDER BY month;


-- 4. High-value customers
SELECT 
    customer_id,
    name,
    SUM(revenue) AS lifetime_value
FROM customers
GROUP BY customer_id, name
HAVING lifetime_value > 5000;
