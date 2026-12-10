create database employee;
use employee;
create  table departments(department_id int unique,department_name varchar(100));
create table location(location_id int unique,location varchar(10));
drop table departments;
drop table location;
-- ANSWERS --
-- table creation departments,location,employee --
create  table departments(department_id int primary key,department_name varchar(100));
create table location(location_id int primary key,location varchar(10));
create table employees(employee_d int,employee_name varchar(50),gender enum('Male','Female'),age int,hire_date date,designation  varchar(10),department_id int,foreign key(department_id) references departments(department_id),location_id int,foreign key(location_id) references location(location_id),salary  decimal(10,2));
-- adding column email to employees table --
alter table employees add email varchar(50);
select * from employees;
-- modify the data type of designation --
alter table employees modify designation varchar(100);
-- Drop age column --
alter table employees drop age;
-- rename hire_date column name in empoyees --
ALTER TABLE employees
RENAME COLUMN hire_date TO date_of_joining;
Alter table departments rename to Department_info;
-- rename location column in employees --
Alter table location rename to Locations;
-- truncate employees table --
truncate table employees;
-- drop database employee --
drop database employee;
-- create employee,departments,employees tables with new constraints --
create database employee;
use employee;
create  table departments(department_id int primary key unique,department_name varchar(100) not null unique);
create table location(location_id int auto_increment primary key ,location varchar(10) not null unique);
alter table location modify location varchar(30);
create table employees(employee_id int primary key unique,employee_name varchar(50) not null,gender enum('M','F') ,age int check(age>=18),hire_date date default(current_date()),designation  varchar(10),department_id int,foreign key(department_id) references departments(department_id),location_id int,foreign key(location_id) references location(location_id),salary  decimal(10,2));
