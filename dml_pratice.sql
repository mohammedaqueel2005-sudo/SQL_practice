INSERT INTO customers 
(
    first_name, 
    last_name, 
    email, 
    phone, 
    city, 
    country
)
VALUES
(
    'Mohammed',
    'Aqueeo',
    'aqueel@example.com',
    '138930189',
    'Bengaluru',
    'India'
);

SELECT * FROM customers;

INSERT INTO categories
(category_name, description)
VALUES
('Dairy', 'Dairy Products'),
('Gym', 'Gym Products'),
('Cold drinks', 'cold drinks description');

SELECT * FROM categories;

UPDATE products
SET stock_quantity = 50
WHERE product_id = 1;

UPDATE Products
SET is_active = FALSE;

UPDATE products
SET price = price + 100;

UPDATE products
SET price = price + 200
WHERE product_id = 3;

SELECT * FROM products;


INSERT INTO departments(department_name)
VALUES ('Tech');

SELECT * FROM departments;

DELETE FROM departments
WHERE department_id = 4;

SELECT * FROM orders;

-- order_item_id: 1, 2
SELECT * FROM order_items
WHERE order_id = 1;

DELETE FROM orders
WHERE order_id = 1;