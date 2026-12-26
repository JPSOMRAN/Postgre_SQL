SELECT emp_id, REVERSE(LEFT(REVERSE(TRIM(COALESCE(dept, ''))), 2)) AS dept_tail2
FROM employees
ORDER BY emp_id
LIMIT 3;