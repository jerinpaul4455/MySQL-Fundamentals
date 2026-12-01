-- wild card characters % _
-- used to substitute one or more characters in a string

select * from employees;

select * from employees
WHERE first_name  LIKE "j%";

select * from employees
WHERE first_name  LIKE "jo%";

select * from employees
WHERE job LIKE "_eo";

select * from employees
WHERE hire_date LIKE "2006-__-__";

select * from employees
WHERE job LIKE "_a%";









