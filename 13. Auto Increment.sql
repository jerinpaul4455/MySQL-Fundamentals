drop table transactions;

create table transactions(
	 transaction_id INT PRIMARY KEY AUTO_INCREMENT,
     amount DECIMAL(5,2)
);

SELECT * FROM transactions;

INSERT INTO transactions(amount)
values(1.00);

INSERT INTO transactions(amount)
values(3.00);

INSERT INTO transactions(amount)
values(2.00);

ALTER TABLE  transactions
AUTO_INCREMENT =1000;

DELETE FROM transactions;

INSERT INTO transactions(amount)
values(1.99);

INSERT INTO transactions(amount)
values(2.99);

INSERT INTO transactions(amount)
values(3.99);