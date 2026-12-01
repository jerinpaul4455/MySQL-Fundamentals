-- subquery
-- a query within another query
-- query(subquery)

SELECT *FROM employees;

select first_name,last_name,hourly_pay,
      ( select avg(hourly_pay) from employees) as avg_pay
from employees;


select first_name,last_name,hourly_pay
from employees
where hourly_pay > (select avg(hourly_pay)from employees);

select * from transactions;

select first_name,last_name
from customer
where customer_id in
(select  DISTINCT customer_id 
from transactions
where customer_id is not null); -- (1,2,3)

-- DISTINCT  used to remove the repeated data 

select first_name,last_name
from customer
where customer_id not in
(select  DISTINCT customer_id 
from transactions
where customer_id is not null); -- (1,2,3)



