-- ! DQL - data query language

SELECT * FROM products;
-- * is called wild card which means to select all the columns in the data

SELECT
    product_id, 
    product_name AS p_name, 
    stock_quantity
FROM products;

SELECT
    product_id, 
    product_name AS "Product Name", -- if given without "" it will error & if you alias in camel case give it in "" or the letters are converted to lower 
    stock_quantity
FROM products;

SELECT * FROM customers;

SELECT DISTINCT country FROM customers;

SELECT * FROM products
WHERE price > 200;

-- GIve me products having stock qty > 0 and price < 150
SELECT * FROM products
WHERE stock_quantity > 0 
    AND price < 150;

-- give me products having 0 as stock qty price < 150
SELECT * FROM products
WHERE stock_quantity = 0
    OR price < 150;

-- give me products which are not actve
SELECT * FROM products
WHERE is_active = FALSE;

--or USE THIS
SELECT * FROM products
WHERE NOT is_active;

-- give me products having price > 120 and price < 200
SELECT * FROM products
WHERE price > 120 
    AND price < 200;

-- OR
SELECT * FROM products
WHERE price BETWEEN 120 AND 200; -- Both 120 and 200 are inclusive

SELECT * FROM categories;

-- GIVE ME PRODUCTS FROM ELECTRONICS OR BOOKS CATEGORIES
SELECT * FROM products
WHERE category_id = 1 
OR category_id = 3
OR category_id = 4;

-- OR
SELECT * FROM products
WHERE category_id IN (1, 3, 4);

INSERT INTO products
(product_name, price, stock_quantity, category_id)
VALUES
('Wireless keyboard', 100, 20, 1),
('Wireless mouse', 50, 10, 1),
('Wireless headphones', 200, 15, 1);

-- give me products having product names starting with wireless
SELECT * FROM products
WHERE product_name LIKE 'Wireless%';

DELETE FROM products
WHERE product_id = 32;

SELECT * FROM products
WHERE product_name LIKE '%less%';

-- give me customer name who does not have a phone number
SELECT * FROM customers
WHERE phone IS NULL;

SELECT 
    first_name,
    last_name,
    COALESCE(phone, 'Phone no unavailable') AS "Phone no", -- (COALESCE) this replaces null with the message typed in the (phone, message)
    COALESCE(city, 'No City') AS City
FROM customers;

--give me products from cheapest to expensive
SELECT * FROM products
ORDER BY price ASC;

--give me products from cheap to expensive in each category
SELECT * FROM products
ORDER BY category_id, price;

-- GIVE ME top 5 most expensive products
SELECT * FROM products
ORDER BY price DESC 
LIMIT 5;

-- ! PAGINATION
SELECT * FROM products
ORDER BY product_id
LIMIT 5
OFFSET 5; -- 'OFFSET 5' SKIPS 5 ROWS

-- frontend page: 1, 2, 3
-- page 1: offset: 0
-- page 2: offset: 10
-- page 3: offset: 10 + 10

-- OFFSET = (page - 1) * limit