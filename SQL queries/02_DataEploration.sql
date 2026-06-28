use hr_analytics;

#Check total employees
select count(*) as total_employees
from employees;

#Head of Records
select *
from employees
limit 10;

#Check Departments
select distinct department
from employees;

#employee distribution by department
select
department,
count(*) as employee_count
from employees
group by department
order by employee_count desc;

#Gender distribution
select
gender,
count(*) as total
from employees
group by gender;

#employee status analysis
select
status,
count(*) as employees
from employees
group by status;

#Salary overview
select
avg(salary) as average_salary,
min(salary) as minimum_salary,
max(salary) as maximum_salary
from employees;

#Experience overview
select
avg(eperience_years) as average_experience,
min(eperience_years) as minimum_experience,
max(eperience_years) as maximum_experience
from employees;

#performance rating distribution
select
performance_rating,
count(*) as employees
from employees
group by performance_rating
order by performance_rating desc;

#Checking missing values
select
count(*) - count(employee_id) as missing_employee_id,
count(*) - count(department) as missing_department,
count(*) - count(salary) as missing_salary
from employees;

