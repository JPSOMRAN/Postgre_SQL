SELECT emp_id, REPLACE(TRIM(dept), ' ', '_') AS dept_slug
FROM employees
ORDER BY emp_id
LIMIT 3;