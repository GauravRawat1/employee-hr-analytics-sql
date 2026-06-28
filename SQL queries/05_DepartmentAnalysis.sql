use hr_analytics;

#Department overview
select
department,
count(*) as total_employees,
round(avg(salary),2) as avg_salary,
round(avg(performance_rating),2) as avg_performance
from employees
group by department
order by total_employees desc;

#department salary comparison
select
department,
sum(salary) as total_salary_expense
from employees
group by department
order by total_salary_expense desc;

#Employee Distribution by gender in depts
select
department,
gender,
count(*) as employee_count
from employees
group by department, gender
order by department;

#Hiring trend analysis
select
year(hire_date) as joining_year,
count(*) as employee_joined
from employees
group by joining_year
order by joining_year;

#Hiring trend by dept
select
department,
year(hire_date) as joining_year,
count(*) as new_hires
from employees
group by department, joining_year
order by joining_year;

#Department performance rating
select
department,
round(avg(performance_rating),2) as avg_rating,
rank() over(
    order by avg(performance_rating) desc
) as department_rank
from employees
group by department;

#Attribute by department
select
department,
count(*) as employee_left
from employees
where status = 'left'
group by department
order by employee_left desc;

#Attribute rate by dept
select
department,
round(sum(status = 'left')/count(*)*100,2) as attribute_rate
from employees
group by department
order by attribute_rate desc;

#Department exp level
select
department,
round(avg(eperience_years),2) as avg_experience
from employees
group by department
order by avg_experience desc;

#Department summary report
select
department,
count(*) as total_employees,
round(avg(salary),2) as avg_salary,
round(avg(performance_rating),2) as avg_rating,
round(avg(eperience_years),2) as avg_experience,
sum(status = 'left') as employee_left
from employees
group by department;
