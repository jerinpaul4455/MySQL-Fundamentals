-- on delete set null = when fk is deleted,replace with null
-- on delete cascade = when a fk is deleted , delete row

select*from transactions;

select*from customer;

delete from customer 
where customer_id = 4;

-- cannot delete a foreign key row error

SET foreign_key_checks=0;

delete from customer 
where customer_id = 4;

-- now the 4 customer is deleted but the transactions customer_id show the customer

select*from transactions;

-- now we can replace the customer_id with null or delete the full row with cascade

INSERT INTO customer
values(4,"poppy","puff",2,"ppuff@gmail.com");

CREATE TABLE transactions(
      transaction_id INT PRIMARY KEY AUTO_INCREMENT,
      amount DECIMAL (5,2),
      customer_id INT,
      order_date date,
      FOREIGN KEY(customer_id) REFERENCES customer(customer_id)
      ON DELETE SET NULL
);
-- if we create a new table we can use this method 


-- if we allready have created table means we use this method 

ALTER TABLE transactions DROP FOREIGN KEY transactions_ibfk_1;

ALTER TABLE transactions
ADD CONSTRAINT transactions_ibfk_1
FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
ON DELETE SET NULL;

SELECT*FROM transactions;

DELETE FROM customer
WHERE customer_id = 4;

SELECT *FROM transactions
WHERE customer_id = 4;


SHOW create table transactions;

ALTER TABLE transactions
ADD CONSTRAINT transactions_ibfk_1
FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
ON DELETE CASCADE ;

DELETE FROM customer
WHERE customer_id = 4;



