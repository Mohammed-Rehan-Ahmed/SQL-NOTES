create database myDB;
use myDB;

-- creating table
create table employees(
	employee_id int,
    first_name varchar(50),
    last_name varchar(50),
    hourly_pay decimal(5, 2),
    hire_date Date
);

select * from employees;

-- Altering table
alter table employees
add phone_number varchar(15);

select * from employees;

alter table employees
rename column phone_number to email;

select * from employees;

alter table employees
modify column email varchar(200);

alter table employees
modify email varchar(100)
after last_name;

select * from employees;

alter table employees 
drop column email;

select * from employees

-- inserting rows 
insert into employees
values (1, "Eugene", "Krabs", 25.50, "2025-01-02");

insert into employees
values (2, "Squidward", "Tentacles", 15.00, "2025-01-04"),
		(3, "Spongebob", "Squarepants", 12.50, "2025-01-10"),
        (4, "Patrick", "Star", 12.50, "2025-01-15"),
        (5, "Sandy", "Cheeks", 17.25, "2025-01-18");

select * from employees;

-- select 
Select first_name, last_name from employees;

select * 
from employees
where employee_id = 2;

select * 
from employees
where first_name = "Spongebob";

select * 
from employees
where hourly_pay >= 15;

select * 
from employees
where employee_id != 1;

-- UPDATE AND DELETE
update employees
set hourly_play =11.50
where employee_id = 4;

select * from employees;
set  SQL_SAFE_UPDATES = 0;

Delete from employees
where employee_id = 4;
select * from employees;

insert into employees
values (4, "Patrick", "Star", 12.50, "2025-01-15");

-- AUTOCOMMIT
-- Lets say we accidently deleted our table
set autocommit = off;
commit;
delete from employees;
select * from employees;

rollback;
select * from employees;

-- CREATE CURRENT DATE/TIME
CREATE TABLE test(
	my_date DATE,
    my_time Time,
    my_datetime datetime
);
select * from test;
insert into test
values(current_date(), current_time(), now());
select * from test;

insert into test
-- this + 1 returns the next date
values(current_date() + 1, Null, null);
select * from test;

insert into test
-- this - 1 returns the yesterday's date
values(current_date() - 1, Null, null);
select * from test;

-- UNIQUE CONSTRAINT
-- it ensures all values in a column are all different
create table products(
	product_id int,
-- can also write:- product_name varchar() unique;
    product_name varchar(50),
    price decimal(4, 2)
);

-- to add unique constraint
alter table products 
add constraint
unique(product_name);

select * from products;

insert into products
values  (100, "Burger", 3.99),
		(101, "Fries", 1.88),
        (102, "Soda", 1.00),
        (103, "Ice Cream", 1.50),
        (101, "Fries", 1.75);
-- error:- Duplicate entry


insert into products
values  (100, "Burger", 3.99),
		(101, "Fries", 1.88),
        (102, "Soda", 1.00),
        (103, "Ice Cream", 1.50);
select * from products;

-- NOT NULL CONSTRAINT
-- a value within a column cannot be a null value

alter table products
modify price decimal(4, 2) not null;
select * from products;

insert into products
values (104, "Cookie", Null);
-- error:- column price cannol be null

-- Instead
insert into products
values (104, "Cookie", 0);
select * from products;

-- CHECK CONSTRAINT
-- Used to limit what values can be placed in a column
select * from employees;
-- adding check constraint to employees table
alter table employees
add constraint chk_hourly_pay check(hourly_pay > 10);

select * from employees;
insert into employees
values (6, "Sheldon", "plankton", 5.00, "2025-03-19");
-- ERROR:- check constraint chk_hourly_pay violated

insert into employees
values (6, "Sheldon", "plankton", 11.00, "2025-03-19");
select * from employees;

-- To drop check constraint
alter table employees
drop check chk_hourly_pay;

-- DEFAULT CONSTRAINT
-- If we didn't specify a value to a column we can set a default values

Select * from products;