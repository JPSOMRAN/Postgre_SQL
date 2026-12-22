--ws means with separater
/* ============================================================================
   File 3: 25_concat_ws_delimiter.sql
   Target DB: employeedb
   Q: How do you format each employee as "dept - full_name" using a delimiter
      and excluding NULL department values?
   ============================================================================ */
SELECT
    emp_id,
    CONCAT_WS(' - ', dept, f_name, l_name) AS dept_employee
FROM employees
WHERE dept IS NOT NULL
ORDER BY emp_id
LIMIT 3;
/* Output (illustrative):
 emp_id |       dept_employee
--------+----------------------------
1	"IT - Raj - Sharma"
2	"HR - Priya - Singh"
3	"IT - Arjun - Verma"
-- Explanation: CONCAT_WS(sep, ...) inserts the separator only between non-NULL
   values, avoiding double hyphens or leading/trailing separators.
*/