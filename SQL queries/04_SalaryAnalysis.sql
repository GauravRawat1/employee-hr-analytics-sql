use hr_analytics;

#Overall salary statistics
select
round(avg(salary),2) as average_salary,
min(salary) as minimul_salary,
max(salary) as maximum_salary
from employees;

#Average salary by department
select
department,
round(avg(salary),2) as average_salary
from employees
group by department
order by average_salary desc;

#Highest paid employees
select
employee_name,
department,
job_role,
salary
from employees
order by salary desc
limit 15;

#Lowest paid employees
select
employee_name,
department,
Job_role,
salary
from employees
order by salary asc
limit 15;

#Salary distribution by department
select
department,
count(*) as employee_count,
round(avg(salary),2) as avg_salary,
min(salary) as min_salary,
max(salary) as max_salary
from employees
group by department;

#Salary category
select
employee_name,
salary,
case
when salary < 50000
then 'Low salary'
when salary between 50000 and 100000
then 'Mediium salary'
else 'High salary'
end as salary_category
from employees
order by salary desc;

#Count employees by salary category
select
case
when salary < 50000
then 'Low salary'
when salary between 50000 and 100000
then 'Mediium salary'
else 'High salary'
end as salary_category,
count(*) as employees
from employees
group by salary_category;

#Salary ranking
select
employee_name,
department,
salary,
rank() over(
    order by salary desc    
)as salary_rank
from employees;

#Department wise salary ranking
Select
employee_name,
department,
salary,
rank() over(
    partition by department
    order by salary desc
) as dept_salary_rank
from employees;

#Top 3 salaries from each department
with ranked_salary as(
    select
    employee_name,
    department,
    salary,
    rank() over(
        partition by department
        order by salary desc
    ) as rank_salary
from employees
)
select *
from ranked_salary
where rank_salary <= 3;

