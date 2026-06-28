use hr_analytics;

#OverAll HR dashboard KPI
select
count(*) as total_employees,
sum(status = 'Active') as active_employees,
sum(status = 'Left') as left_employees,
round(avg(salary),2) as average_salary,
round(avg(performance_rating),2) as average_rating
from employees;

#Top 10 Highest performing employees
select
employee_name,
department,
job_role,
eperience_years,
performance_rating
from employees
order by performance_rating desc,
eperience_years desc
limit 10;

#Employees requiring attention
select
employee_name,
department,
performance_rating,
status
from employees
where performance_rating <=2;

#Highest salary and Highest performance employees
select
employee_name,
department,
salary,
performance_rating
from employees
where salary >
(
    select avg(salary)
    from employees
)
and performance_rating > 4;

#Employee experience segmentation
select
case
when eperience_years <= 2
then 'Fresher'
when eperience_years between 3 and 7
then 'Mid_Level'
else 'Experienced'
end as experience_group,
count(*) as employees
from employees
group by experience_group;

#Salary VS performance analysis
select
performance_rating,
round(avg(salary),2) as average_salary
from employees
group by performance_rating
order by performance_rating desc;

#Employee ranking within dept
with ranked_employee as
(
    select
    employee_name,
    department,
    performance_rating,
    rank() over(
        partition by department
        order by performance_rating desc
    ) as performance_rank
    from employees
)
select * 
from ranked_employee
where performance_rank <= 3;

#Recent Hiring analysis
select
employee_name,
department,
hire_date
from employees
order by hire_date desc
limit 15;

#Department Health score
select
department,
round(avg(performance_rating),2) as avg_rating,
round(avg(salary),2) as avg_salary,
round(avg(eperience_years),2) as avg_experience,
round(sum(status ='Left')/ count(*)*100,2) as attribute_rate
from employees
group by department;

#Final employee insights query
select
department,
count(*)as employees,
round(avg(salary),2) as avg_salary,
round(avg(performance_rating),2) as avg_rating,
sum(status = 'Left') as employee_left
from employees
group by department;

