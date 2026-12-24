--Q2same as q1 but select whose empid=1


--SELECT
--    emp_id,
--    CONCAT_WS(':', emp_id, f_name, l_name, dept, salary) AS emp_summary
--FROM employees WHERE emp_id=1;

--1	"1:Raj:Sharma:IT:50000.00"


--Q3 same as Q2 but no colon ':' bw raj and sharma

SELECT
    CONCAT_WS(':', emp_id,CONCAT_WS(' ', f_name, l_name), dept, salary) AS emp_summary
FROM employees WHERE emp_id=1;

--1:Raj Sharma:IT:50000.00