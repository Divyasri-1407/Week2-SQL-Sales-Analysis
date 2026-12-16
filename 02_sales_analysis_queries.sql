-- WEEK 2: SQL FOR DATA ANALYSIS
-- Project: Sales Analysis using MySQL
-- Dataset: 200 sales records, one table named sales
-- Run after creating/importing the sales table with 01_create_sales_table.sql.

USE week2_sales_project;

-- 1. Verify the dataset
SELECT COUNT(*) AS total_records FROM sales;
SELECT * FROM sales LIMIT 10;

-- 2. Top 5 customers by total revenue
SELECT customer_name, SUM(total_price) AS total_revenue
FROM sales
GROUP BY customer_name
ORDER BY total_revenue DESC
LIMIT 5;

-- 3. Average order value by category
SELECT category, AVG(total_price) AS average_order_value
FROM sales
GROUP BY category
ORDER BY average_order_value DESC;

-- 4. Overall average order value
SELECT AVG(total_price) AS overall_average_order_value
FROM sales;

-- 5. Top 5 customers by average order value
SELECT customer_name, AVG(total_price) AS average_order_value
FROM sales
GROUP BY customer_name
ORDER BY average_order_value DESC
LIMIT 5;

-- 6. Top 5 customers by order frequency
SELECT customer_name, COUNT(order_id) AS total_orders
FROM sales
GROUP BY customer_name
ORDER BY total_orders DESC
LIMIT 5;

-- 7. Top 10 customers by total revenue, including order count
SELECT customer_name, COUNT(order_id) AS total_orders,
       SUM(total_price) AS total_revenue
FROM sales
GROUP BY customer_name
ORDER BY total_revenue DESC
LIMIT 10;

-- 8. Category-wise sales analysis
SELECT category, COUNT(order_id) AS total_orders,
       SUM(total_price) AS total_revenue,
       AVG(total_price) AS average_order_value
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- 9. Region-wise sales analysis
SELECT region, COUNT(order_id) AS total_orders,
       SUM(total_price) AS total_revenue,
       AVG(total_price) AS average_order_value
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- 10. Classify each order using CASE
SELECT order_id, customer_name, total_price,
       CASE
           WHEN total_price >= 20000 THEN 'High Value'
           WHEN total_price >= 10000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS order_category
FROM sales
ORDER BY total_price DESC;

-- 11. Aggregate the CASE classifications
SELECT
    CASE
        WHEN total_price >= 20000 THEN 'High Value'
        WHEN total_price >= 10000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category,
    COUNT(*) AS total_orders,
    SUM(total_price) AS total_revenue,
    AVG(total_price) AS average_order_value
FROM sales
GROUP BY order_category
ORDER BY total_revenue DESC;

-- 12. Orders priced above the overall average order value
SELECT customer_name, total_price
FROM sales
WHERE total_price > (SELECT AVG(total_price) FROM sales)
ORDER BY total_price DESC;

-- 13. Category revenue contribution percentage
SELECT category,
       SUM(total_price) AS category_revenue,
       ROUND(SUM(total_price) * 100 /
             (SELECT SUM(total_price) FROM sales), 2) AS revenue_percentage
FROM sales
GROUP BY category
ORDER BY revenue_percentage DESC;

-- 14. Find the category with the highest revenue using a subquery
SELECT category, SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
HAVING SUM(total_price) = (
    SELECT MAX(category_revenue)
    FROM (
        SELECT SUM(total_price) AS category_revenue
        FROM sales
        GROUP BY category
    ) AS category_totals
);
