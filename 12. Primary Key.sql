CREATE TABLE transactions(
             transaction_id INT PRIMARY KEY,
             amount DECIMAL(4,2)
             
);

SELECT *FROM  transactions;

ALTER TABLE transactions
ADD CONSTRAINT PRIMARY KEY (transactions_id);

-- it is used if table allready exist

ALTER TABLE transactions
ADD CONSTRAINT PRIMARY KEY (amount);

-- we can only have one primary key for a table

INSERT INTO transactions
values(1001,3.99),(1002,3.33);

INSERT INTO transactions
values(1001,3.99);

-- duplicate transaction id can't be accepted because we use primary key

INSERT INTO transactions
values(NULL,3.99);

-- NULL value also can't be used in primary key

SELECT amount FROM transactions 
WHERE transaction_id = 1001;


