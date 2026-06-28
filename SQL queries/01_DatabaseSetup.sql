create database hr_analytics;
use hr_analytics;

# Create employee table
create table employees(
    employee_id int primary key,
    employee_name varchar(100),
    gender varchar(20),
    age int,
    department varchar(50),
    job_role varchar(50),
    hire_date date,
    eperience_years int,
    salary decimal(10,2),
    performance_rating int,
    status varchar(20),
    city varchar(50)
);

# Import dataset
load data local infile 'C:/Users/gaura/OneDrive/Desktop/Data Analyst mini Projects/Employee HR analysis using SQL/DataSet/employee_hr_analytics_dataset.csv'
into table employees
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

# Verify import
select * from employees limit 10;

# Checking total record
select count(*)
from employees;


