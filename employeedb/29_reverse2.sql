SELECT emp_id, f_name, REVERSE(f_name) AS rev_name
FROM employees
ORDER BY emp_id
LIMIT 3;