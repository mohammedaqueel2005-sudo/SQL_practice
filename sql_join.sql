-- give meall orders including the employee details of the employee who processed that order
-- ONLY INCLUDE ORDERS PUNCHED BY EMPLOYEES
SELECT * FROM orders;

SELECT * FROM orders AS o
INNER JOIN employees AS e
ON o.employee_id = e.employee_id;

-- GIVE ME ALL ORDERS AND INCLUDE EMPLOYEE DETAILS OF EMPLOYEE WHO PROCESSED THAT ORDER AND DIRECTLY COMING FROM THE CUSTOMER
-- KEEP EMPLOYEE DETAILS EMPTY
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o
LEFT JOIN employees AS e ON o.employee_id = e.employee_id;

-- right join
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o
RIGHT JOIN employees AS e ON o.employee_id = e.employee_id;

-- OUTER JOIN
SELECT o.status,
    o.order_id,
    e.email,
    e.first_name
FROM orders AS o
FULL OUTER JOIN employees AS e ON o.employee_id = e.employee_id;

-- CROSS JOIN
SELECT * FROM departments
CROSS JOIN categories;

-- give me all customer who did not place any order
SELECT 
    c.first_name,
    c.email,
    o.status,
    o.order_id
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
WHERE o.status IS NULL AND o.order_id IS NULL;

-- GIVE ME ORDERS WHICH NOT BEEN PAYED
SELECT
    o.order_id,
    o.status,
    p.payment_id,
    p.status
FROM orders AS o
LEFT JOIN payments AS p ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- give information about all orders that are there in the db
-- include info about order_items, product, customer and category the product belongs to

SELECT 
    o.order_id,
    o.status, 
    oi.product_id,
    oi.unit_price, 
    p.product_name,
    p.price,
    c.category_name,
    cu.first_name,
    cu.last_name  
FROM orders AS o
INNER JOIN order_items AS oi ON oi.order_id = o.order_id
LEFT JOIN products AS p ON p.product_id = oi.product_id
LEFT JOIN categories AS c ON c.category_id = p.category_id
LEFT JOIN customers AS cu ON cu.customer_id = o.customer_id;

-- give me info about employees including about there manager info

SELECT
    e.first_name AS "Employee First Name",
    e.last_name AS "Employee Last Name",
    m.first_name AS "Manager First Name",
    m.last_name AS "Manager Last Name"
FROM employees AS e
LEFT JOIN employees AS m ON m.employee_id = e.manager_id;