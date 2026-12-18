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
/*
"IT"	5
"Security"	2
"Marketing"	5
"R&D"	2
"Operations"	3
"Finance"	4
"Sales"	3
"Deposit"	2
"HR"	3
"Legal"	2
*/


--SELECT dept, SUM(salary)  FROM employees GROUP BY dept;
/*
"IT"	280000.00
"Security"	144000.00
"Marketing"	226600.00
"R&D"	161000.00
"Operations"	216000.00
"Finance"	274000.00
"Sales"	212000.00
"Deposit"	102000.00
"HR"	143000.00
"Legal"	172000.00
*/