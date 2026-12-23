/* ============================================================================
   File: 34_TRIM_PRACTICE.sql
   Target DB: employeedb (standalone checks + employee column checks)
   ============================================================================ */


/* 1. [TRIM + LENGTH]
   Q: How do you prove leading/trailing spaces were removed from '   ALRIGHT   '?
*/
SELECT
    LENGTH('   ALRIGHT   ') AS raw_len,
    LENGTH(TRIM('   ALRIGHT   ')) AS trimmed_len;
/* Output:
 raw_len | trimmed_len
---------+-------------
      13 |           7
-- A: TRIM() strips outer spaces first; outer LENGTH() counts the remaining characters.
*/

/* 2. [LTRIM / RTRIM + LENGTH]
   Q: How do you check whether spaces are only on the left or only on the right?
*/
SELECT
    LENGTH(LTRIM('   ALRIGHT   ')) AS after_ltrim,
    LENGTH(RTRIM('   ALRIGHT   ')) AS after_rtrim;
/* Output:
 after_ltrim | after_rtrim
-------------+-------------
          10 |          10
-- A: Each side drops 3 spaces, so 13 -> 10 on either directional trim.
*/

/* 3. [TRIM characters + LENGTH]
   Q: How do you strip leading/trailing zeros or dots and confirm the new length?
*/
SELECT
    LENGTH(TRIM(BOTH '0' FROM '000420')) AS len_no_zeros,
    TRIM(LEADING '.' FROM '...emp_id') AS clean_label;
/* Output:
 len_no_zeros | clean_label
--------------+-------------
            3 | emp_id
-- A: TRIM(... FROM ...) removes matching edge characters, not just spaces.
*/

/* 4. [UPPER/LOWER + LENGTH]
   Q: Does changing case change character length in PostgreSQL?
*/
SELECT
    f_name,
    LENGTH(f_name) AS orig_len,
    LENGTH(UPPER(f_name)) AS upper_len
FROM employees
ORDER BY emp_id
LIMIT 3;
/* Output (illustrative):
 f_name | orig_len | upper_len
--------+----------+-----------
 Aarav  |        5 |         5
-- A: UPPER() / LOWER() keep the same character count for standard ASCII names.
*/

/* 5. [COALESCE + TRIM + LENGTH on employeedb]
   Q: How do you measure trimmed dept names safely when NULLs might exist?
*/
SELECT
    emp_id,
    LENGTH(TRIM(COALESCE(dept, ''))) AS dept_clean_len
FROM employees
ORDER BY emp_id
LIMIT 5;
/* Output (observed in pgAdmin 4):
 emp_id | dept_clean_len
--------+----------------
      1 |              2
      2 |              2
      3 |              2
      4 |              7
      5 |              2
-- A: COALESCE(dept, '') prevents NULLs from poisoning the expression; TRIM()
--    removes outer spaces; LENGTH() counts the final characters (2, 2, 2, 7, 2).
*/
