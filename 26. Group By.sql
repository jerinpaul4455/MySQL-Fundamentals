-- GROUP BY = aggregate all rows by a specific column
-- often used with aggregate functions
-- example: sum(), max(), min(), avg(),count()

select*from transactions;

ALTER TABLE transactions
ADD order_date DATE;

UPDATE transactions
set order_date = "2023-01-01"
WHERE transaction_id = 1000;

UPDATE transactions
set order_date = "2023-01-01"
WHERE transaction_id = 1001;

UPDATE transactions
set order_date = "2023-01-02"
WHERE transaction_id = 1002;

UPDATE transactions
set order_date = "2023-01-02"
WHERE transaction_id = 1003;

UPDATE transactions
set order_date = "2023-01-03"
WHERE transaction_id = 1004;

INSERT INTO transactions
values (1005,2.49,4,"2023-01-03");

INSERT INTO transactions
values (1006,5.48,NULL,"2023-01-03");

-- GROUP BY

SELECT sum(amount),order_date
from transactions
GROUP BY order_date;

SELECT MAX(amount),order_date
from transactions
GROUP BY order_date;

SELECT min(amount),order_date
from transactions
GROUP BY order_date;

SELECT AVG(amount),order_date
from transactions
GROUP BY order_date;

SELECT COUNT(amount),order_date
from transactions
GROUP BY order_date;

SELECT sum(amount),customer_id
from transactions
group by customer_id;

SELECT MAX(amount),customer_id
from transactions
group by customer_id;

SELECT min(amount),customer_id
from transactions
group by customer_id;

SELECT AVG(amount),customer_id
from transactions
group by customer_id;

SELECT COUNT(amount),customer_id
from transactions
group by customer_id;

SELECT COUNT(amount),customer_id
from transactions
group by customer_id -- WHERE can't be used so we use HAVING 
HAVING COUNT(amount) > 1 AND customer_id IS NOT NULL;

