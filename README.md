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
   using the syntax,drop database if exists employee;create database employee;use employee;
2. Departments Table:
   Ensure that the "department_id" uniquely identifies each department.using syntax,create table  department(department_id int primary key auto_increment,department_name varchar(50) unique     not null);
   Set up constraints on the "department_name" to avoid duplicate and null entries using syntax,alter table department modify department_name varchar(100) not null;
3.	Location Table:
	Established a mechanism to automatically generate unique identifiers for each location, ensuring that they are incremented sequentially using syntax,create table location(location_id int    primary key auto_increment,location_name varchar(30) not null);
   Implement constraints to prevent the insertion of null and duplicate locations using syntax,alter table location add constraint unique_location_name unique (location_name);
4.	Employees Table:
   Guaranteed that each employee has a distinct identifier,Create a restriction to ensure that the employee's name is always provided.using syntax,create table employees(emp_id int primary     key auto_increment,emp_name varchar(50) not null);
  	Limit the acceptable values for the "gender" field to only 'M' or 'F'using syntax,alter table employee add column gender char(1) check (gender in ('m','f'));
  	Enforced a condition to ensure that the employee's age is 18 or above using syntax,alter table employee add column age int check(age>=18);
  	Automatically assign the current date to the "hire_date" field if not specified using syntax,alter table employee add  hire_date date default(current_date);
  	Established links between the "department_id" and "location_id" fields in the "employees" table and their respective table using syntax,alter table employee add department_id int;
   alter table employee add constraint employee_dept foreign key (department_id) references Department(department_id);
   alter table employee add location_id int;
   alter table employee add constraint employee_location foreign key (location_id) references location(location_id);

  	
  	
     	
   
 
