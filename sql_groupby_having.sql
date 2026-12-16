SELECT * FROM products;

SELECT COUNT(*) FROM products;

-- GIVE ME TOTAL NO OF PRODUCTS IN EACH CATEGORY

SELECT category_id, COUNT(*) FROM products
GROUP BY category_id;

-- GIVE ME TOTAL NO OF ACTIVE AND INACTIVE
-- PRODUCTS IN EACH CATEGORY

SELECT category_id, is_active, COUNT(*)
FROM products
GROUP BY category_id, is_active; 

-- give me total no of products in each category
-- include cateogry name in the results

SELECT 
    p.category_id,
    c.category_name,
    COUNT(*) AS total_products
FROM products AS p
LEFT JOIN categories AS c ON c.category_id = p.category_id
GROUP BY p.category_id, c.category_name;

-- give me total no of products in each categories
-- AND GIVE CATEGORIES HAVING > 5 PRODUCTS
SELECT category_id, COUNT(*) 
FROM products
GROUP BY category_id 
HAVING COUNT(*) > 5; 

-- WE DO NOT USE "WHERE" BECAUSE IT CHECKS EACH ROWS OF THE ORIGINAL TABLE
-- "HAVING" CHECKS ROWS OF THE AGGREAGATED TABLE

-- FIND DEPARTMENTS HAVING MORE THAN ONE EMPLOYEE,
-- WHERE THE COMBINED SALARY OF THE WHOLE DEPARTMENT EXCEEDS 200000 RUPEES 

SELECT * FROM departments;

SELECT * FROM employees;

SELECT
    department_id,
    COUNT(*),
    SUM(salary) AS total_dept_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 1 AND SUM(salary) > 150000;

-- with department name
SELECT 
    d.department_id,
    d.department_name,
    COUNT(e.employee_id),
    SUM(e.salary) AS total_dept_salary
FROM employees AS e
LEFT JOIN departments AS d ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name 
HAVING COUNT(e.employee_id) > 1 AND SUM(e.salary) > 150000;

-- FIND DEPARTMENTS HAVING MORE THAN ONE MANAGED EMPLOYEE,
-- WHERE THE COMBINED SALARY OF THE WHOLE DEPARTMENT EXCEEDS 200000 RUPEES 

SELECT
    department_id,
    COUNT(*),
    SUM(salary) AS total_dept_salary
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY department_id
HAVING COUNT(*) > 1;