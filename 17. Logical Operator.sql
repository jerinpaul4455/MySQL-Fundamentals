ALTER TABLE employees
ADD COLUMN job VARCHAR(25) AFTER hourly_pay;

SELECT * FROM employees; 

UPDATE employees
SET job ="police"
WHERE employees_id=2;

UPDATE employees
SET job ="racer"
WHERE employees_id=3;

UPDATE employees
SET job ="CM"
WHERE employees_id=4;

UPDATE employees
SET job ="software developer"
WHERE employees_id=5;

UPDATE employees
SET job ="CEO"
WHERE employees_id=1;

SELECT * FROM employees
WHERE hire_date <"2026-01-01"  AND job = "software developer";

SELECT * FROM employees
WHERE job= "ceo" OR job = "cm";

select *from employees
where not job = "cm" and not job = "racer";

select * from employees
where hire_date between "2025-02-22" and "2028-09-23" ;

select *from employees
where job in ("ceo","cm","racer");







