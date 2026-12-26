SELECT email, POSITION('@' IN email) AS at_pos
FROM employees
WHERE email IS NOT NULL
ORDER BY emp_id
LIMIT 3;