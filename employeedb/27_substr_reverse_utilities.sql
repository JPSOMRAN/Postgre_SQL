/* ============================================================================
   File 5: 27_substr_reverse_utilities.sql
   Target DB: employeedb
   Q: How do you extract a 10-digit mobile number after '+91 ' with SUBSTR()
      and also inspect reversed first names?
   ============================================================================ */
SELECT
    emp_id,
    SUBSTR('+91 9876543210', 5, 10) AS mobile_10_digit,
    f_name,
    REVERSE(f_name) AS reversed_f_name
FROM employees
ORDER BY emp_id
LIMIT 3;
/* Output (illustrative):
 emp_id | mobile_10_digit | f_name | reversed_f_name
--------+-----------------+--------+-----------------
1	"9876543210"	"Raj"	"jaR"
2	"9876543210"	"Priya"	"ayirP"
3	"9876543210"	"Arjun"	"nujrA"
-- Explanation: SUBSTR(str, start, len) uses 1-based indexing to slice fixed
   offsets; REVERSE() flips character order in the projection only.
*/