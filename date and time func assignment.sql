create database da;
use da;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary DECIMAL(10,2),
    joining_date DATE,
    birth_date DATE
);

INSERT INTO employees
(emp_name, department, salary, joining_date, birth_date)
VALUES
('Ravi', 'IT', 55000, '2022-01-15', '1998-05-20'),
('Priya', 'HR', 48000, '2021-06-10', '1997-08-15'),
('Arun', 'IT', 72000, '2020-03-25', '1995-12-10'),
('Sneha', 'Finance', 65000, '2023-02-18', '1999-01-25'),
('Kiran', 'HR', 52000, '2022-11-05', '1996-07-12'),
('Anil', 'IT', 60000, '2024-01-20', '2000-03-30'),
('Divya', 'Finance', 75000, '2019-09-12', '1994-11-18'),
('Manoj', 'Sales', 45000, '2023-07-01', '1998-02-14'),
('Pooja', 'Sales', 58000, '2021-12-20', '1997-06-22'),
('Suresh', 'IT', 68000, '2020-08-30', '1995-10-05');

select * from employees;
-- MySQL Interview Practice — 20 Questions
-- Use the employees table and data given above.
-- 1.	Display the current date and time.
select now() as date_time;
-- 2.	Display only the current date.
select curdate() as today_date;
-- 3.	Display only the current time.
select curtime() as timenow;
-- 4.	Display each employee's name and the year in which they joined.
select emp_name as emp, year(joining_date) as JOD from employees;
-- 5.	Display each employee's name and joining month number.
select emp_name as emp, month(joining_date) as month_no from employees;
-- 6.	Display each employee's name and joining day.
select emp_name as emp, dayname(joining_date) as days from employees;
-- 7.	Display each employee's name and the day of the week on which they joined.
select emp_name as emp, dayofweek(joining_date) as day_of_week from employees;
-- 8.	Display each employee's name and the number of days they have worked until today.
select emp_name as emp, datediff(curdate(),joining_date) as days_worked from employees;
-- 9.	Display employees who joined more than 1000 days ago.
select *  
from employees
where datediff(curdate(), joining_date) > 1000;
-- 10.	Display each employee's name, joining date, and the date one year after their joining date.
select emp_name, joining_date, date_add(joining_date, interval 1 year) as after_year 
from employees;
-- 11.	Display each employee's name and the date 30 days after their joining date.
select emp_name,joining_date, date_add(joining_date, interval 30 day) as after_30days
from employees;
-- 12.	Display each employee's name and the date 6 months before their joining date.
select emp_name, date_sub(joining_date, interval 6 month) as before_6m
from employees;
-- 13.	Display employees who joined within the last 3 years.
select * 
from employees
where joining_date >= date_sub(curdate(),interval 3 year) ;

-- 14.	Display employee names and joining dates in the format DD-MM-YYYY.
select emp_name, date_format(joining_date, "%d-%m-%Y") as joining_date
from employees;
-- 15.	Display employee names and joining dates in the format 15 January 2022.
select emp_name, date_format(joining_date, "%d %M %Y") as joining_date
from employees;
-- 16.	Convert the string '25-08-2024' into a MySQL date.
select str_to_date('25-08-2024', '%d-%m-%y') as MySQL_date
from employees;
-- 17.	Convert the string '15/January/2023' into a MySQL date.
select str_to_date('15/January/2023', '%d/%M/%Y' ) as MySQL_date;
-- 18.	Display the MySQL server version.
select version() as MySQL_version;
-- 19.	Display the current database name and current MySQL user.
select database() as curdatabase, current_user() as curuser;
-- 20.	Insert a new employee and display the automatically generated employee ID.
insert into employees (emp_name, joining_date) values ('anil','2026-12-12');
select last_insert_id() as new_emp_id ;

select * from employees;

