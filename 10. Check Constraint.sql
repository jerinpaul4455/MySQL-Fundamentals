select *from employees;

CREATE TABLE employees (
	employees_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hourly_pay DECIMAL(5,2),
    hire_date DATE
	CONSTRAINT chk_hourly_pay CHECK (hourly_pay >= 10.99)

);

ALTER TABLE employees
ADD CONSTRAINT chl_hourly_pay CHECK (hourly_pay >=10.99);

INSERT INTO employees
VALUES (6,"ram","kumar",5.00,"2020-09-23");

-- we can't insert value less than 10.99 because of the check constraint

ALTER TABLE employees
DROP CHECK chl_hourly_pay;

-- it is use to drop the check constraint