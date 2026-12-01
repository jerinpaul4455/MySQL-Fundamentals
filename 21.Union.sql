SELECT  first_name, last_name FROM employees
UNION 
SELECT first_name,last_name FROM customer;

-- show all the names but not duplicate

SELECT  first_name, last_name FROM employees
UNION ALL
SELECT first_name,last_name FROM customer;

-- it show all the names with duplicate