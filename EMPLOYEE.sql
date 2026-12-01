create database employee;
use employee;
create table Department (Department_id int primary key auto_increment,
Department_name varchar(100) unique not null);
create table location(location_id int primary key auto_increment,location varchar(30));
select * from location;
create table employees(emp_id int primary key ,emp_name varchar(50) not null , 
gender enum('M','F'),age int check (age>=18),
hire_date date default(current_date),designation varchar(100),
Department_id int,location_id int,
salary decimal(10,2),foreign key(department_id) references department(Department_id),
foreign key(location_id) references location(location_id));
select * from employees;
alter table employees add email varchar (100);
alter table employees modify  designation varchar(100);
alter table employees drop age;
select * from employees;
alter table employees rename column hire_date to date_of_joining;
select * from employees;
rename table Department to department_info;
select * from Department_info;
rename table location to locations;
select * from locations;
truncate table employees;
drop table employees;
drop database employee;
drop database if exists employee;
create database employee;
use employee;
create table Department(department_id int primary key  auto_increment,
department_name varchar(100) unique not null);
alter table department modify department_name varchar(100) not null;
create table location(location_id int primary key auto_increment,location_name varchar(30) not null);
alter table location add constraint unique_location_name unique (location_name);
select * from locations;
create table employee(emp_id int primary key auto_increment,emp_name varchar(50) not null);
alter table employee add column gender char(1) check (gender in ('m','f'));
alter table employee add column age int check(age>=18);
select * from employee;
alter table employee add  hire_date date default(current_date);
select * from employee;
alter table employee add department_id int;
alter table employee add constraint employee_dept foreign key (department_id) references Department(department_id);
alter table employee add location_id int;
alter table employee add constraint employee_location foreign key (location_id) references location(location_id);
select * from employee;




