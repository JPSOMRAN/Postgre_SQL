/* Extract the 10-digit mobile number after '+91 ' */
--SELECT SUBSTR('+91 9876543210', 5, 10) AS mobile_number;
-- Expected output: 9876543210
/* Preview a short text slice on an existing employeedb table */

SELECT
    emp_id,
    CONCAT_WS(' ', f_name, l_name) AS full_name,
    SUBSTR(email, 1, 12) AS email_preview
FROM employees
ORDER BY emp_id
LIMIT 5;
