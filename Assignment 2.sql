use employee;
select * from employees1;

INSERT INTO departments1 (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO location (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

INSERT INTO employees1 (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);


--  a query to retrieve distinct salaries from the Employees table. 
select distinct salary from employees1;

-- alias
-- Provide aliases for the "age" and "salary" columns as "Employee_Age" and "Employee_Salary", respectively. 
select age as employee_age,salary as  employee_salary from employees1;

-- where clause and operators
--  Retrieve employees with a salary greater than ₹50000 and hired before 2016-01-01. 
select * from employees1 where salary>50000 and hire_date <'2016-01-01';
--  Find the employee whose designation is missing and fill it with "Data Scientist". 
update employees1 set designation='data scientist' where designation is null;
set sql_safe_updates=0;


-- order by
--  Find employees sorted by department ID in ascending order and salary in descending order. 
select employee_name,department_id,salary from employees1 order by department_id asc , salary desc;
-- limit
-- Display the first 5 employees hired in the year 2018. 
select employee_name,hire_date from employees1 where year(hire_date)=2018 order by hire_date asc limit 5;

select * from departments1;
-- AGGREGATE FUNCTIONS
-- Calculate the sum of all salaries in the Finance department. 
SELECT SUM(E.salary) AS total_salary
FROM employees1 E
INNER JOIN departments1 D
ON E.department_id = D.department_id
WHERE D.department_name = 'Finance';

-- Find the minimum age among all employees. 
select min(age) as minimum_age  from employees1;

-- Group by
--  List the maximum salary for each location. 
select l.location ,max(e.salary) as max_salary from employees1 e inner join location l on e.location_id=l.location_id group by l.location;
--  Calculate the average salary for each designation containing the word 'Analyst'. 
select designation,avg(salary) as avg_salary from employees1 where designation like '%analyst' group by designation;

-- HAVING
-- Find departments with less than 3 employees.
SELECT D.department_name,
       COUNT(E.employee_id) AS total_employees
FROM departments1 D
INNER JOIN employees1 E
ON D.department_id = E.department_id
GROUP BY D.department_id, D.department_name
HAVING COUNT(E.employee_id) < 3;
-- Find locations with female employees whose average age is below 30. 
select location_id,avg(age) as avg_age from employees1 where gender='f' group by location_id having avg(age)<30;


-- Inner Join: 
--  List employee names, their designations, and department names where employees are assigned to a department. 
SELECT E.employee_name,
       E.designation,
       D.department_name
FROM employees1 E
INNER JOIN departments1 D
ON E.department_id = D.department_id;

-- Left Join: 
-- List all departments along with the total number of employees in each department, including departments with no employees. 
SELECT D.department_id,
       D.department_name,
       COUNT(E.employee_id) AS total_employees
FROM departments1 D
LEFT JOIN employees1 E
ON D.department_id = E.department_id
GROUP BY D.department_id, D.department_name;

select * from employees1;
select * from location;
select * from departments1;

-- right join
-- Display all locations along with the names of employees assigned to each location. If no employees are assigned to a location, display NULL for employee name.
SELECT L.location,
       E.employee_name
FROM employees1 E
RIGHT JOIN location L
ON E.location_id = L.location_id;