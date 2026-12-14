-- database creation
create database employee;
-- table creation
create table departments1(department_id int primary key,department_name varchar(100));
create table location(location_id int primary key,location varchar(30));
create table employees1(employee_id int primary key,employee_name varchar(50) ,gender enum('M','F'),age int,hire_date date,designation varchar(100),department_id int,location_id int,salary decimal(10,2));
-- table alteration
alter table employees1 add email varchar(100);
alter table employees1 modify designation varchar(200);
alter table employees1 drop column  age;
alter table employees1 rename column hire_date to date_of_joining;


-- Table Renaming
rename table departments1 to department_info;
rename table location to locations;

-- Table Truncation
truncate table employees1;

-- Database and table dropping
drop table employees1;
drop database employee;

-- constraints
-- database recreaation
create database employee;
use employee;
drop table departments1;
create table departments1(department_id int primary key,department_name varchar(100) not null unique);
desc departments1;
drop table location;
create table location(location_id int primary key auto_increment ,location varchar(30) not null unique);
desc location;
drop table employees1;
create table employees1(employee_id int primary key,employee_name varchar(50) not null ,gender enum('M','F'),age int not null check(age >=18),hire_date date default(current_date),designation varchar(100),department_id int,location_id int,salary decimal(10,2),foreign key(department_id)references departments1(department_id),foreign key(location_id) references location(location_id));
desc employees1;
