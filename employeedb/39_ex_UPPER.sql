--Q4:keep empid:fname:UPPERCASE_dept_name


SELECT
    CONCAT_WS(':', emp_id,f_name, UPPER(dept))
	AS emp_summary
FROM employees WHERE emp_id=4;

--4:Suman:FINANCE