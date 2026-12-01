-- ROLLUP , extension of group by clause
-- produces another row and show the grand total (super- aggregate value)

select*from transactions;

select sum(amount),order_date
from transactions
group by order_date with rollup;

select count(transaction_id),order_date
from transactions
group by order_date with rollup;

select count(transaction_id)as "no of order",customer_id
from transactions
group by customer_id with rollup;

select*from employees;

select sum(hourly_pay)as hourly_pay,employees_id
from employees
group by employees_id with rollup;


