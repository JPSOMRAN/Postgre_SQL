SELECT emp_id, REVERSE(SUBSTR(f_name, 1, 3)) AS rev_prefix
FROM employees
ORDER BY emp_id
LIMIT 3;