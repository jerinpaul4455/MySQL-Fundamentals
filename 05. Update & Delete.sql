UPDATE employees
SET hourly_pay = 15.66
WHERE employees_id =5;

SELECT *FROM employees;

UPDATE employees
SET hire_date ="2004-06-21",
    hourly_pay= 10.99
WHERE employees_id =5;

UPDATE employees
SET hire_date = NULL
WHERE employees_id =5;

UPDATE employees
SET hourly_pay = 15.66;
-- it is used to change / update all the employees hourly_pay to 15.66

DELETE FROM employees
WHERE employees_id =1;







