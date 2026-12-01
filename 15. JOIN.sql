INSERT INTO transactions(amount,customer_id)
VALUES (1.00,NULL);

SELECT *FROM transactions;

SELECT *FROM customer;

INSERT INTO customer (first_name,last_name)
VALUES ("poppy","puff");

SELECT *FROM transactions INNER JOIN customer
ON transactions.customer_id = customer.customer_id;

-- this gives only the matching customer_id in both tables

SELECT transaction_id,amount, first_name,last_name
FROM transactions INNER JOIN customer
ON transactions.customer_id = customer.customer_id;

-- we can get some columns from the table 

SELECT *FROM transactions LEFT JOIN  customer
ON transactions.customer_id = customer.customer_id;

-- it will display  everything from the left table and matching data from the right table 

SELECT *FROM transactions RIGHT JOIN customer
ON transactions.customer_id = customer.customer_id;

-- it will display full table from the right and matching data fron the left table if a customer has no transactions it will not display if the customer get a transaction it will be added and display



