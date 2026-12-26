SELECT emp_id, SUBSTRING(email FROM 2) AS email_from_2
FROM employees
WHERE email IS NOT NULL
ORDER BY emp_id
LIMIT 3;