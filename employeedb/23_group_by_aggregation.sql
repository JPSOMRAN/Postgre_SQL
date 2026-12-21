/* ============================================================================
   File 1: 23_group_by_aggregation.sql
   Target DB: employeedb
   Q: How many employees are in each department, and what is the average salary
      for departments with at least 2 employees?
   ============================================================================ */
SELECT
    dept,
    COUNT(*) AS headcount,
    ROUND(AVG(salary), 2) AS avg_salary
FROM employees
WHERE dept IS NOT NULL
GROUP BY dept
HAVING COUNT(*) >= 2
ORDER BY headcount DESC, dept ASC;
/* Output (illustrative):
"IT"	5	56000.00
"Marketing"	5	45320.00
"Finance"	4	68500.00
"HR"	3	47666.67
"Operations"	3	72000.00
-- Explanation: WHERE filters rows before grouping; GROUP BY builds buckets;
   HAVING filters aggregated groups; COUNT/AVG summarize each department.
*/