
-- ! DDL (Data Definition Language) - CREATE OR MODIFIES THE TABLE

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY, -- Value cannot be null and it should be unique
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO departments (department_name)
VALUES
('Sales'),
('Support'),
('Warehouse');

SELECT * FROM departments;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_no VARCHAR(20),
    bio TEXT, -- TEXT is used when length of the string cannot be determined before iteself
    job_title VARCHAR(50) NOT NULL,
    salary INT NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    hire_date DATE NOT NULL,
    last_login TIMESTAMP,
    employee_status VARCHAR(20) NOT NULL DEFAULT 'active'
        CHECK (employee_status IN ('active', 'on_leave', 'terminated')),
    created_at TIMESTAMP NOT NULL DEFAULT now(),
    department_id INT REFERENCES departments(department_id),
    manager_id INT REFERENCES employees(employee_id)
);

INSERT INTO employees (first_name, last_name, email, phone_no, bio, job_title, salary, is_active, hire_date, last_login, employee_status, department_id, manager_id)
VALUES
('Rahul', 'Sharma', 'rahul.sharma@company.com', '9876543210', 'Experienced sales professional', 'Sales Manager', 60000, TRUE, '2023-01-15', '2026-11-18 09:30:00', 'active', 1, NULL),
('Priya', 'Reddy', 'priya.reddy@company.com', '9876543211', 'Customer support specialist', 'Support Executive', 55000, TRUE, '2023-03-20', '2026-11-18 10:00:00', 'active', 2, 1),
('Amit', 'Kumar', 'amit.kumar@company.com', '9876543212', 'Warehouse operations specialist', 'Warehouse Manager', 70000, TRUE, '2022-06-10', '2026-11-17 16:45:00', 'active', 3, 1),
('Sneha', 'Patel', 'sneha.patel@company.com', '9876543213', 'Sales representative', 'Sales Executive', 45000, TRUE, '2024-02-01', '2026-11-18 11:15:00', 'active', 1, 1),
('Arjun', 'Mehta', 'arjun.mehta@company.com', '9876543214', 'Customer service specialist', 'Support Specialist', 65000, TRUE, '2023-08-12', '2026-11-18 14:20:00', 'active', 2, NULL),
('Kavya', 'Nair', 'kavya.nair@company.com', '9876543215', 'Inventory management specialist', 'Inventory Executive', 40000, TRUE, '2024-05-15', '2026-11-17 12:00:00', 'active', 3, 5),
('Vikram', 'Singh', 'vikram.singh@company.com', '9876543216', 'Employee currently on leave', 'Sales Executive', 50000, TRUE, '2023-11-05', '2026-11-10 09:00:00', 'on_leave', 1, 5),
('Ananya', 'Das', 'ananya.das@company.com', '9876543217', 'Customer support team leader', 'Support Team Leader', 75000, TRUE, '2022-09-25', '2026-11-18 15:30:00', 'active', 2, NULL);


-- add new column
ALTER TABLE employees
ADD COLUMN internal_note VARCHAR(100) NOT NULL DEFAULT 'N/A';

SELECT * FROM employees;

-- rename column
ALTER TABLE employees
RENAME COLUMN internal_note TO hr_note;

--remove column
ALTER TABLE employees
DROP COLUMN hr_note;

