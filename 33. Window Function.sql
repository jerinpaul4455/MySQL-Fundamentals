-- window function

select*from employees
order by salary desc;

select first_name,last_name,salary,
		row_number() over(order by salary desc) as high_salary  -- over() is window = shows how we want to view our table data
from employees;                                                 -- row_number = give the row number data 

select first_name,last_name,salary,
		row_number() over(order by salary desc) as high_salary,
        rank() over(order by salary desc) as high_salary_r,  
        dense_rank() over(order by salary desc) as high_salary_dr
from employees;        


select first_name,last_name,salary,
		row_number() over(partition by hourly_pay order by salary desc) as high_salary  
from employees;   


