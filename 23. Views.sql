-- views
-- a virtural table based on the result-set of an SQL statement 
-- the fields in a view are fields from one or more real tables in the dataset
-- they're not real tables,but can be interacted with as if they were
-- the view table data will be changed or add if the main table data is changed or add 

SELECT *FROM employees;

CREATE VIEW employees_attendance AS 
select first_name,last_name
FROM employees;

SELECT *FROM employees_attendance
ORDER BY last_name asc;

DROP VIEW employees_attendance;

select *from customer;

ALTER TABLE customer
ADD COLUMN email  VARCHAR(50);

UPDATE customer
set email="ffish@gmail.com"
WHERE customer_id=1;

UPDATE customer
set email="llobster@gmail.com"
WHERE customer_id=2;

UPDATE customer
set email="bbase@gmail.com"
WHERE customer_id=3;

UPDATE customer
set email="ppuff@gmail.com"
WHERE customer_id=4;

CREATE VIEW customer_emails AS
SELECT email FROM customer;

SELECT *FROM customer_emails;

INSERT customer
values(5,"pearl","krabs",null,"pkrabs@gmail.com");

-- new data from the main table will be updated in the view table 




