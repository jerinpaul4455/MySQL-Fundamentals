-- self join 
-- join another copy of a table to itself
-- used to compare rows of the same table
-- helps to display a hairarchy of data

select*from customer;

ALTER TABLE customer
ADD referral_id int;

UPDATE customer
set referral_id =1
WHERE customer_id=2;

UPDATE customer
set referral_id =2
WHERE customer_id=3;

UPDATE customer
set referral_id =2
WHERE customer_id=4;

select*from customer AS a
inner join customer AS b
on a.referral_id = b.customer_id;

select a.customer_id, a.first_name,a.last_name,b.first_name,b.last_name
from customer AS a
inner join customer AS b
on a.referral_id = b.customer_id;

select a.customer_id, a.first_name,a.last_name,
CONCAT (b.first_name,b.last_name) AS "referred_by"
from customer AS a
inner join customer AS b
on a.referral_id = b.customer_id;

select a.customer_id, a.first_name,a.last_name,
CONCAT (b.first_name,b.last_name) AS "referred_by"
from customer AS a
left join customer AS b
on a.referral_id = b.customer_id;

SELECT * FROM employees;

update employees
set supervisor_id=1
where employees_id=5;

ALTER TABLE employees
ADD supervisor_id int;

update employees
set supervisor_id=4
where employees_id=2;

update employees
set supervisor_id=2
where employees_id=3;

SELECT *FROM employees AS a
INNER JOIN employees AS b
ON a.supervisor_id = b. employees_id;

SELECT a.first_name,a.last_name,
CONCAT(b.first_name," ",b.last_name)AS "reports to"
FROM employees AS a
INNER JOIN employees AS b
ON a.supervisor_id = b. employees_id;

SELECT a.first_name,a.last_name,
CONCAT(b.first_name," ",b.last_name)AS "reports to",b.job
FROM employees AS a
INNER JOIN employees AS b
ON a.supervisor_id = b. employees_id;

SELECT a.first_name,a.last_name,
CONCAT(b.first_name," ",b.last_name)AS "reports to"
FROM employees AS a
left JOIN employees AS b
ON a.supervisor_id = b. employees_id;

SELECT a.first_name,a.last_name,
CONCAT(b.first_name," ",b.last_name)AS "reports to",b.job
FROM employees AS a
left JOIN employees AS b
ON a.supervisor_id = b. employees_id;

