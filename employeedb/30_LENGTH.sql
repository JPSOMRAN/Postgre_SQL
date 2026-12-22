--SELECT LENGTH('HEY You')
--7

--SELECT LENGTH(l_name) from employees
/*
6
5
5
5
*/

SELECT * FROM employees WHERE LENGTH(f_name)>5;
/*
5	"Kavita"	"Rao"	"kavita.rao@example.com"	"HR"
9	"Anjali"	"Mehta"	"anjali.mehta@example.com"	"Finance"
11	"SomyaRanjan"	"Mallik"	"somyaranjan.mallik@example.com"	"R&D"
12	"Deeptiprasad"	"Sahu"	"deeptiprasad.sahu@example.com"	"IT"
*/