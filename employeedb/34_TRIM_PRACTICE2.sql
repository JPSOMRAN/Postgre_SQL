SELECT emp_id, LENGTH(TRIM(COALESCE(dept, ''))) AS dept_clean_len
FROM employees
ORDER BY emp_id
LIMIT 5;