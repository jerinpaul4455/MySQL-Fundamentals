-- limit clause is used to limit the number of records
-- useful if you're working with a lot of data
-- can be used to display a large data on pages (pagination)

SELECT *FROM customer
LIMIT 1;

SELECT *FROM customer
LIMIT 2;

SELECT *FROM customer
ORDER BY last_name LIMIT 1;

SELECT *FROM customer
ORDER BY last_name DESC LIMIT 1;

SELECT *FROM customer
LIMIT 2,1;



