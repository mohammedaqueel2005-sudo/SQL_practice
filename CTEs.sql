-- CTE - Commom Table Expresion

SELECT 
    c.category_name,
    category_stats.category_sales
FROM (
    SELECT p.category_id AS stat_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
        LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
) AS category_stats
LEFT JOIN categories AS c ON c.category_id = category_stats.stat_id
WHERE category_sales > 500;

--WITH var_name AS (
--    ... SQL
--)

-- CTE'S are clean and readable form of subqueries

WITH category_stats AS (
    SELECT p.category_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
        LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
)
SELECT 
    c.category_name,
    category_stats.category_sales
FROM category_stats
LEFT JOIN categories AS c ON c.category_id = category_stats.category_id;

-- we can have multiple CTE's per query
-- WE can use previous CTE in the next CTE

-- GIVE ME CATEGORY WITH THE HIGHEST SALES
WITH category_stats AS (
    SELECT p.category_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
        LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
),
highest_selling_category AS (
    SELECT * FROM category_stats
    ORDER BY category_sales DESC LIMIT 1
)
SELECT
    c.category_name,
    highest_selling_category.category_sales
FROM highest_selling_category
LEFT JOIN categories AS c ON c.category_id = highest_selling_category.category_id;
    
-- CTE's are REUSABLE

-- give me total spend of a customer
-- also give avg spend of all customer
-- also give me flag TRUE or FALSE basis of if the customer have above avg spending

WITH customer_total AS (
    SELECT 
    o.customer_id,
    SUM(oi.quantity * oi.unit_price) AS customer_spend
    FROM orders AS o
    LEFT JOIN order_items AS oi ON oi.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY o.customer_id
)
SELECT 
    ct.customer_id,
    ct.customer_spend,
    ROUND((SELECT AVG(customer_spend) FROM customer_total), 2) AS avg_spend,
    ct.customer_spend > (SELECT AVG(customer_spend) FROM customer_total) AS is_above_avg
FROM customer_total AS ct;