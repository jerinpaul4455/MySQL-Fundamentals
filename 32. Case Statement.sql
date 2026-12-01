-- case statements

select*from employees; 

select first_name,last_name,salary,
case
	when salary >= 100000 then "$$$$ MILLIONAIRE $$$$"
    when salary <=100000 then "$$ RICH $$"
END
FROM employees;


select  first_name, last_name,salary,
case
	when salary < 50000 then salary + (salary*0.05)
    when salary > 50000 then salary + (salary*0.07)
END AS new_salary
from employees;



