SELECT emp_id, UPPER(f_name) AS upper_first, LOWER(l_name) AS lower_last
FROM employees
ORDER BY emp_id
LIMIT 3;