SELECT emp_id, f_name, LENGTH(f_name) AS name_len
FROM employees
ORDER BY emp_id
LIMIT 3;