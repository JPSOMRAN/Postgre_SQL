--SELECT * FROM employees ORDER BY f_name;
--SELECT * FROM employees ORDER BY f_name DESC;
--SELECT * FROM employees ORDER BY dept ASC;

--SELECT *
--FROM employees
--ORDER BY dept ASC, f_name ASC;

SELECT emp_id, f_name, dept, salary
FROM employees
ORDER BY dept ASC, salary DESC, emp_id ASC;

