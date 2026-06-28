use hr_analytics;

# Employee Count per Department
select
department,
count(employee_id) as total_employees
from employees
group by department
order by total_employees desc;

#Employee Count per Job Role
select
job_role,
count(*) as employee_count
from employees
group by job_role
order by employee_count desc;

#Average age by department
select
department,
round(avg(age),2) as average_age
from employees
group by department;

#average eperience by department
select
department,
round(avg(eperience_years),2) as average_experience
from employees
group by department;

#Top 10 eperienced employees
select
employee_name,
department,
eperience_years
from employees
order by eperience_years desc
limit 10;

#Highest performers analysis
select
employee_name,
department,
performance_rating
from employees
where performance_rating >= 4
order by performance_rating desc;

#department performance analysis
select
department,
round(avg(performance_rating),2) as avg_rating
from employees
group by department
order by avg_rating desc;

#Active vs left employees by department
select
department,
status,
count(*) as employee_count
from employees
group by department, status
order by department;

#Employees joined after 2020
select
employee_name,
department,
hire_date
from employees
where hire_date >= '2020-01-01'
order by hire_date;

#Experience category
select
employee_name,
eperience_years,
case
when eperience_years <= 2
then 'Fresher'
when eperience_years between 3 and 7
then 'Mid_Level'
else 'Experienced'
end as experience_category
from employees
order by eperience_years desc;