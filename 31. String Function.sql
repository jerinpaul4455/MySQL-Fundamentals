-- String Function

SELECT LENGTH ("jerin");

SELECT first_name, length(first_name)
FROM employees
ORDER BY first_name;

SELECT UPPER("sky");

SELECT LOWER("SKY");

SELECT first_name, UPPER(first_name)
FROM employees;

SELECT TRIM("            sky             ") AS TRIM;

SELECT ("            sky             ") AS TRIM;

SELECT LTRIM("            sky             ") AS TRIM;

SELECT RTRIM("            sky             ") AS TRIM;

SELECT *FROM employees;

SELECT first_name, LEFT(first_name,3)
FROM employees;

SELECT first_name, LEFT(first_name,3), RIGHT(first_name,2), SUBSTRING(first_name,3,2),hire_date,
SUBSTRING(hire_date,6,2)
FROM employees;

select first_name,REPLACE (first_name,"a","x")
FROM employees;

select LOCATE("e","jerin");

select first_name,LOCATE("e",first_name)
FROM employees;

select first_name,last_name,
CONCAT(first_name," ",last_name) AS full_name
FROM employees;