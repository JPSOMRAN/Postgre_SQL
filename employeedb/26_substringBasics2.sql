SELECT emp_id, SUBSTRING(f_name FROM 1 FOR 3) AS f3
FROM employees
ORDER BY emp_id
LIMIT 3;