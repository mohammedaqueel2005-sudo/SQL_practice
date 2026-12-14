-- give me total customers on our platform
SELECT * FROM customers;

SELECT 
    COUNT(*) AS "customer count",
    COUNT(phone) AS "customer with phone no" 
FROM customers;

SELECT COUNT(DISTINCT country) FROM customers;

-- GIVE ME TOTAL REVENUE ACROSS ALL THE ORDERS

SELECT 
    order_item_id,
    quantity,
    unit_price,
    unit_price * quantity AS total_selling_price
 FROM order_items;

SELECT SUM(unit_price * quantity) AS REVENUE
FROM order_items;

-- GIVE AVERAGE PRICE OF ALL PRODUCT ACROSS ALL PRODUCTS
SELECT AVG(price) AS "Average Price" FROM products;

SELECT ROUND(AVG(PRICE), 2) AS avg_price FROM products;

-- GIVE ME MIN PRICE AND MAX PRICE ACROSS  ALL PRODUCTS
SELECT MIN(PRICE) AS min_price, MAX(price) AS max_price FROM products;

