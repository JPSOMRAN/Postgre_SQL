/* ============================================================================
   File 4: 26_substring_extraction.sql
   Target DB: employeedb
   Q: How do you extract the domain after '@' from employee emails using
      PostgreSQL string slicing/functions?
   ============================================================================ */
SELECT
    emp_id,
    email,
    SUBSTRING(email FROM POSITION('@' IN email) + 1) AS email_domain
FROM employees
WHERE POSITION('@' IN email) > 0
ORDER BY emp_id
LIMIT 3;
/* Output (illustrative):
 emp_id |         email         | email_domain
--------+-----------------------+--------------
1	"raj.sharma@example.com"	"example.com"
2	"priya.singh@example.com"	"example.com"
3	"arjun.verma@example.com"	"example.com"
-- Explanation: POSITION() finds the 1-based '@' index, and SUBSTRING(... FROM ...)
   slices everything after it without hardcoding domain length.
*/