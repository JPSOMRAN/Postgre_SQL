--SELECT CONCAT('Hello ', 'World');
--SELECT CONCAT(f_name , l_name) FROM employees;

--ALIAS eg fname+lname=FullName
SELECT emp_id ,CONCAT (f_name, l_name) AS FullName,dept,salary FROM employees;