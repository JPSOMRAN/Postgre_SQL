SELECT
    email,
    SUBSTRING(email FROM 1 FOR POSITION('@' IN email) - 1) AS username,
    SUBSTRING(email FROM POSITION('@' IN email) + 1) AS domain
FROM employees
WHERE POSITION('@' IN email) > 0
ORDER BY emp_id
LIMIT 5;

/*
"raj.sharma@example.com"	"raj.sharma"	"example.com"
"priya.singh@example.com"	"priya.singh"	"example.com"
"arjun.verma@example.com"	"arjun.verma"	"example.com"
"suman.patel@example.com"	"suman.patel"	"example.com"
"kavita.rao@example.com"	"kavita.rao"	"example.com"
*/