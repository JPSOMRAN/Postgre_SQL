/*
=========================================================
Fix emp_id for Bobzy The King (61 -> 31) and Resync Seq
=========================================================
*/


-- BEGIN;

/* 1. Update Bobzy's primary key to 31 */
-- UPDATE employees
-- SET emp_id = 31
-- WHERE email = 'bobzy.theking@example.com'
--   AND emp_id = 61;

/* 2. Resync the sequence so the next INSERT gets 32 */
-- SELECT setval(
--     pg_get_serial_sequence('employees', 'emp_id'),
--     COALESCE((SELECT MAX(emp_id) FROM employees), 1),
--     true
-- );

-- COMMIT;

/* 3. Verify rows 30 and 31 */
-- SELECT emp_id, f_name, l_name, email, dept, salary, hire_date
-- FROM employees
-- WHERE emp_id IN (30, 31)
-- ORDER BY emp_id;

/*
Expected Output:
 emp_id |  f_name   |  l_name   |            email              |   dept    |  salary  | hire_date
--------+-----------+-----------+-------------------------------+-----------+----------+------------
     30 | Volodymyr | Zelenskyy | volodymyr.zelenskyy@example.com | Legal     | 84000.00 | 2019-05-20
     31 | Bobzy     | The King  | bobzy.theking@example.com     | Marketing |  5600.00 | 2015-05-31
(2 rows)
*/
