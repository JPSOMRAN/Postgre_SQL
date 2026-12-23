--SELECT LEFT('HELLO CAPTAIN',5)
--HELLO
--SELECT RIGHT('HELLO CAPTAIN',5)
--PTAIN

--ADvanced

/* Q: Return the first 2 characters of each employee's first name for 3 rows. */
SELECT
    emp_id,
    f_name,
    LEFT(f_name, 2) AS name_prefix
FROM employees
ORDER BY emp_id
LIMIT 3;
-- Output (illustrative):
--  emp_id | f_name | name_prefix
-- --------+--------+-------------
--    1    	"Raj"	    "Ra"
--    2	    "Priya"	    "Pr"
--    3	    "Arjun"	    "Ar"
