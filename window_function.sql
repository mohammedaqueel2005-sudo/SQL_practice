-- give me total product price sum on category level

SELECT 
    category_id,
    SUM(price)
FROM products
GROUP BY category_id;

-- WINDOW FUNTIONS performs aggregation but without reducing or neccesarily updating the structure
-- of the result from the original table

-- WINDOW FUNCTION
SELECT
 product_name,
 price,
 category_id,
 SUM(price) OVER (PARTITION BY category_id) AS category_total_price
FROM products;

-- without affecting or reducing the table structure
-- give me average price across all the products

SELECT 
    *,
    AVG(price) OVER () AS avg_price -- () AGGREGATES OVER THE ENTIRE TABLE
FROM products;

-- give rank to a product based on how pricy it is
SELECT 
    product_name,
    price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS prod_row_no,
    RANK() OVER (ORDER BY price DESC) AS prod_rank,
    DENSE_RANK() OVER (ORDER BY price DESC) AS prod_dense_rank
FROM products;