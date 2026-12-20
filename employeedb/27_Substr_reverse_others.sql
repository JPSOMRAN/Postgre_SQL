/* Extract the 10-digit mobile number after '+91 ' */
SELECT SUBSTR('+91 9876543210', 5, 10) AS mobile_number;
-- Expected output: 9876543210
