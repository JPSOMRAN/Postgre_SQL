/* ============================================================================
   File 2: 24_concat_strings.sql
   Target DB: employeedb
   Q: How do you return a single display column combining first name, a space,
      and last name for the first 3 employees?
   ============================================================================ */
SELECT
    emp_id,
    CONCAT(f_name, ' ', l_name) AS full_name
FROM employees
ORDER BY emp_id
LIMIT 3;
/* Output (illustrative):
 emp_id |   full_name
--------+---------------
1	"Raj Sharma"
2	"Priya Singh"
3	"Arjun Verma"
-- Explanation: CONCAT() joins text values and skips NULL arguments instead of
   turning the entire output NULL.
*/