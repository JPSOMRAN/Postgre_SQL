--SELECT *
--FROM employees
--WHERE f_name LIKE 'A%' OR f_name LIKE 'R%';

--SELECT *
--FROM employees
--WHERE f_name LIKE '%n' OR l_name LIKE '%a';
--while doing for name's last word use small word ie case sensitive

SELECT *
FROM employees
WHERE f_name LIKE 'A%' AND l_name LIKE '%a';

