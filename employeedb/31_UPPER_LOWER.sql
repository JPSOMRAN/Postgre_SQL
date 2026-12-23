--SELECT UPPER(f_name) from employees
/*"RAJ"
"PRIYA"
"ARJUN"
"SUMAN"*/


/* Space-separated (display names; skips NULLs) */
SELECT CONCAT_WS(' ', UPPER(f_name), LOWER(l_name)) AS formatted_name
FROM employees
ORDER BY emp_id
LIMIT 5;

/*
"RAJ sharma"
"PRIYA singh"
"ARJUN verma"
"SUMAN patel"
"KAVITA rao"
*/