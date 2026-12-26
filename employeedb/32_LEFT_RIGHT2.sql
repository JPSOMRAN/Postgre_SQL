SELECT emp_id, LEFT(f_name, 2) AS left2, RIGHT(l_name, 2) AS right2
FROM employees
ORDER BY emp_id
LIMIT 3;