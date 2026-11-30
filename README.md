# MySQL-Assignment-1-DDL-Commands-Constraints
Employee Database
DDL Commands :
1. Table Creation (CREATE),using this synatx employee datatbase created.create  database employee;
use employee;
2. create departments table using syntax,create table department(department_id int primary key auto_increment,department_name varchar(100) unique not null);
   create location table using the syntax,create table location(location_id int primary key auto_increment,location varchar(30));
   create employees table using the syntax,create table employees(emp_id int primary key ,emp_name varchar(50) not null , 
gender enum('M','F'),age int check (age>=18),
hire_date date default(current_date),designation varchar(100),
Department_id int,location_id int,
salary decimal(10,2),foreign key(department_id) references department(Department_id),
foreign key(location_id) references location(location_id));
Table Alteration (ALTER):
Added a new column named "email" to the Employees table to store employee email addresses using the syntax,alter table employees add email varchar (100);
Modified the data type of the "designation" column in the Employeestable to support a wider range of values using the syntax,Modify the data type of the "designation" column in the Employees
table to support a wider range of values.
Drop the “age” column from the Employees table using the syntax,alter table employees drop age;
Rename the “hire_date” column to “date_of_joining” using the syntax,alter table employees rename column hire_date to date_of_joining;
Table Renaming (RENAME):
Renamed the "Departments" table to "Departments_Info" using the syntax,rename table Department to department_info;
Renamed the "Location" table to "Locations" using the syntax,rename table location to locations;
Table Truncation (TRUNCATE):
truncate table employees using the syntax,truncate table employees;
Database & Table Dropping (DROP):
droped the Employees table and then the “employee” database using the syntax,drop table employees;
drop database employee;
Constraints :
1. Database Recreation:
   Droped the 'employee' database if it exists and recreate it using the provided schema, ensuring that all tables are created with the appropriate constraints as instructed.
   using the syntax,drop database if exists employee;create database employee;
2. Departments Table:
   Ensure that the "department_id" uniquely identifies each department.using syntax,create table  departments  department_id int primary key auto_increment,department_name varchar(50) not null);
3. Set up constraints on the "department_name" to avoid duplicate and null entries using syntax,ALTER TABLE DepartmentsMODIFY department_name VARCHAR(50) NOT NULL,
ADD CONSTRAINT uq_department_name UNIQUE (department_name);
4. 
   
 
