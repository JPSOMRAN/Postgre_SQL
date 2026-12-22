--ws means with separater
--SELECT CONCAT_WS(':','One','Two','Three')
/* One:Two:Three*/
SELECT CONCAT_WS(' ',f_name,l_name,salary,dept) AS FullName FROM employees;
/*

"Raj Sharma 50000.00 IT"
"Priya Singh 45000.00 HR"
"Arjun Verma 55000.00 IT"
"Suman Patel 60000.00 Finance"
"Kavita Rao 47000.00 HR"
"Amit Gupta 52000.00 Marketing"
"Neha Desai 48000.00 IT"
*/