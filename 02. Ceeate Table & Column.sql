CREATE TABLE employees (
	employees_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hourly_pay DECIMAL(5,2),
    hire_date DATE

);

SELECT * FROM employees;

RENAME TABLE employees TO workers;

RENAME TABLE workers TO employees;

DROP TABLE employees;

ALTER TABLE employees
ADD Phone_Number VARCHAR(15);

SELECT * FROM employees;

ALTER TABLE employees RENAME COLUMN Phone_Number TO Email;

SELECT * FROM employees;

ALTER TABLE employees
MODIFY COLUMN Email VARCHAR(100);

SELECT * FROM employees;

ALTER TABLE employees
MODIFY Email VARCHAR(100)
AFTER last_name;

ALTER TABLE employees
MODIFY Email VARCHAR(100)
FIRST;

ALTER TABLE employees
DROP COLUMN Email;








