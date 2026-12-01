select * from employees
order by employees_id;

select*from employees
order by last_name desc;

select*from employees
order by last_name asc;

select*from employees
order by first_name desc;

select*from employees
order by hire_date desc;

select *from transactions
order by amount;

-- if tow row has same amount we can order by using other column values

select *from transactions
order by amount asc, customer_id desc;
