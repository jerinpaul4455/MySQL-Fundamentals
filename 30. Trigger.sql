-- trigger = when an event happen ,do something 
--  example: (insert, update, delete)
-- check data , handles error ,auditing tables

select *from employees;

ALTER TABLE employees 
ADD salary DECIMAL (16,2) AFTER hourly_pay;

UPDATE employees
SET salary = hourly_pay * 2080;

select *from employees;

CREATE TRIGGER before_hourly_pay_update
BEFORE UPDATE ON employees
FOR EACH ROW
SET NEW.salary = (NEW.hourly_pay * 2080);

select *from employees;

UPDATE employees
set hourly_pay = 15.55
WHERE employees_id =6;

select *from employees;

UPDATE employees
set hourly_pay = hourly_pay +1;

DELETE from employees 
where employees_id = 6;

CREATE TRIGGER before_hourly_pay_insert
BEFORE INSERT ON employees
FOR EACH ROW
SET NEW.salary = (NEW.hourly_pay*2080);

INSERT INTO employees
values(6,"sheldon","cooper",10,NULL,"manager","2027-10-15",1);

CREATE TABLE ecpenses(
    expense_id int primary key,
    expense_name varchar(50),
    expense_total decimal(10,2)
	
);

SELECT *FROM ecpenses;

INSERT INTO ecpenses
VALUES(1,"salaries",0),
      (2,"supplies",0),
      (3,"taxes",0);
      
UPDATE ecpenses
SET expense_total = (select sum(salary)from employees)
WHERE expense_name= "salaries";

CREATE TRIGGER after_salary_delete
AFTER DELETE ON employees
FOR EACH ROW
UPDATE ecpenses
SET expense_total= expense_total- old.salary
WHERE expense_name="salaries";

SELECT *FROM ecpenses;

DELETE from employees
WHERE employees_id=6;

CREATE TRIGGER after_salary_insert
AFTER INSERT  ON employees
FOR EACH ROW
UPDATE ecpenses
SET expense_total= expense_total + NEW.salary
WHERE expense_name="salaries";

INSERT INTO employees
values(6,"sheldon","cooper",10,NULL,"manager","2027-10-15",1);

select *from employees;
SELECT *FROM ecpenses;


CREATE TRIGGER after_salary_update
AFTER UPDATE ON employees
FOR EACH ROW 
UPDATE ecpenses
SET expense_total= expense_total + (NEW.salary- OLD.salary)
WHERE expense_name= "salaries";

UPDATE employees
SET hourly_pay=100
WHERE employees_id = 1;




