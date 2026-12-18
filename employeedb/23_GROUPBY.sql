--SELECT dept FROM employees GROUP BY dept;
/*
"IT"
"Security"
"Marketing"
"R&D"
"Operations"
"Finance"
"Sales"
"Deposit"
"HR"
"Legal"
*/

--SELECT dept, COUNT(emp_id) FROM employees GROUP BY dept;
SELECT dept, SUM(salary)  FROM employees GROUP BY dept;