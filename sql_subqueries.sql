-- give me all the customer having one canclled order
SELECT *
FROM customers;
SELECT *
FROM orders;

-- using joins
SELECT *
FROM customers AS c
    LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.status = 'cancelled';
-- using subqueries
SELECT *
FROM customers
WHERE customer_id IN (
        SELECT customer_id
        FROM orders
        WHERE status = 'cancelled'
    );

-- give me all the products which are having price > average price across all products
SELECT *
FROM products;
SELECT *
FROM products
WHERE price > (
        SELECT AVG(price)
        FROM products
    );

-- GIVE ME REVENUE SALES ON CATEGORY LEVEL
SELECT *
FROM orders;
SELECT *
FROM order_items;
SELECT p.category_id,
    SUM(oi.quantity * oi.unit_price) AS category_sales
FROM order_items AS oi
    LEFT JOIN products AS p ON p.product_id = oi.product_id
GROUP BY p.category_id;

-- using subqueries
-- derived table
SELECT *
FROM (
    SELECT p.category_id,
        SUM(oi.quantity * oi.unit_price) AS category_sales
    FROM order_items AS oi
        LEFT JOIN products AS p ON p.product_id = oi.product_id
    GROUP BY p.category_id
)
WHERE category_sales > 500;

-- return category name also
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
