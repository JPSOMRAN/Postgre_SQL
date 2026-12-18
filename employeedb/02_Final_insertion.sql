INSERT INTO employees (f_name, l_name, email, dept, salary, hire_date)
VALUES
('Raj', 'Sharma', 'raj.sharma@example.com', 'IT', 50000.00, '2020-01-15'),
('Priya', 'Singh', 'priya.singh@example.com', 'HR', 45000.00, '2019-03-22'),
('Arjun', 'Verma', 'arjun.verma@example.com', 'IT', 55000.00, '2021-06-01'),
('Suman', 'Patel', 'suman.patel@example.com', 'Finance', 60000.00, '2018-07-30'),
('Kavita', 'Rao', 'kavita.rao@example.com', 'HR', 47000.00, '2020-11-10'),
('Amit', 'Gupta', 'amit.gupta@example.com', 'Marketing', 52000.00, '2020-09-25'),
('Neha', 'Desai', 'neha.desai@example.com', 'IT', 48000.00, '2019-05-18'),
('Rahul', 'Kumar', 'rahul.kumar@example.com', 'IT', 53000.00, '2021-02-14'),
('Anjali', 'Mehta', 'anjali.mehta@example.com', 'Finance', 61000.00, '2018-12-03'),
('Vijay', 'Nair', 'vijay.nair@example.com', 'Marketing', 50000.00, '2020-04-19'),
('SomyaRanjan', 'Mallik', 'somyaranjan.mallik@example.com', 'R&D', 82000.00, '2022-03-10'),
('Deeptiprasad', 'Sahu', 'deeptiprasad.sahu@example.com', 'IT', 74000.00, '2021-08-15'),
('Diptiranjan', 'Naik', 'diptiranjan.naik@example.com', 'Deposit', 49000.00, '2022-01-20'),
('Subhankar', 'Pradhan', 'subhankar.pradhan@example.com', 'Sales', 56000.00, '2020-07-12'),
('Rudranarayan', 'Sarangi', 'rudranarayan.sarangi@example.com', 'Operations', 62000.00, '2019-11-05'),
('Aditya', 'Aryan', 'aditya.aryan@example.com', 'Marketing', 58000.00, '2022-06-18'),
('Pritish', 'Behera', 'pritish.behera@example.com', 'Finance', 67000.00, '2021-04-22'),
('Piyush', 'Mishra', 'piyush.mishra@example.com', 'HR', 51000.00, '2020-02-14'),
('Subhakanta', 'Jena', 'subhakanta.jena@example.com', 'Deposit', 53000.00, '2023-01-09'),
('Amulyaratna', 'Sahoo', 'amulyaratna.sahoo@example.com', 'Sales', 64000.00, '2019-09-30'),
('Milan', 'Swain', 'milan.swain@example.com', 'Operations', 59000.00, '2022-10-03'),
('Swarit', 'Singh', 'swarit.singh@example.com', 'R&D', 79000.00, '2021-12-01'),
('Chiranjit', 'Dutta', 'chiranjit.dutta@example.com', 'Security', 54000.00, '2020-05-19'),
('Narendra', 'Modi', 'narendra.modi@example.com', 'Operations', 95000.00, '2014-05-26'),
('Giorgia', 'Meloni', 'giorgia.meloni@example.com', 'Legal', 88000.00, '2022-10-22'),
('Donald', 'Trump', 'donald.trump@example.com', 'Sales', 92000.00, '2017-01-20'),
('Rahul', 'Gandhi', 'rahul.gandhi@example.com', 'Marketing', 61000.00, '2019-05-23'),
('Emmanuel', 'Macron', 'emmanuel.macron@example.com', 'Finance', 86000.00, '2017-05-14'),
('Vladimir', 'Putin', 'vladimir.putin@example.com', 'Security', 90000.00, '2012-05-07'),
('Volodymyr', 'Zelenskyy', 'volodymyr.zelenskyy@example.com', 'Legal', 84000.00, '2019-05-20'),
('Bobzy', 'The King', 'bobzy.theking@example.com', 'Marketing', 5600.00, '2015-05-31');

ON CONFLICT (email) DO UPDATE
SET
    f_name = EXCLUDED.f_name,
    l_name = EXCLUDED.l_name,
    dept = EXCLUDED.dept,
    salary = EXCLUDED.salary,
    hire_date = EXCLUDED.hire_date;

SELECT * FROM employees ORDER BY emp_id;
