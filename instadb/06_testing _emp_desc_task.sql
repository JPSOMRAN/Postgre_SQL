DELETE FROM employees WHERE emp_id = 5;

SELECT setval(
    pg_get_serial_sequence('employees', 'emp_id'),
    COALESCE((SELECT MAX(emp_id) FROM employees), 0),
    true
);

-- 1. Omit salary (defaults to 30000.00), include hire_date
INSERT INTO employees (f_name, l_name, email, dept, hire_date)
VALUES ('Priyansi', 'Singh', 'priyansi.singh.test@example.com', 'HR', '2026-12-14');

-- 2. Include salary, omit hire_date (defaults to CURRENT_DATE)
INSERT INTO employees (f_name, l_name, email, dept, salary)
VALUES ('Aryaman', 'Singhania', 'arymansinghania@example.com', 'HR', 199999.50);

SELECT * FROM employees ORDER BY emp_id;