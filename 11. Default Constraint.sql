SELECT *FROM products;

INSERT INTO products
VALUES (104,"straw",0.00),
       (105,"napkin",0.00),
       (106,"fork",0.00),
       (107,"spoon",0.00);
       
DELETE FROM products
WHERE products_id >=104;


CREATE TABLE products(
	 products_id INT,
     products_name VARCHAR(25),
     price DECIMAL(4,2) DEFAULT 0
);

ALTER TABLE products
ALTER price SET DEFAULT 0;

INSERT INTO products(products_id,products_name)
VALUES (104,"straw"),
	  (105,"napkin"),
      (106,"fork"),
      (107,"spoon");
      

CREATE TABLE transactions(
	 transaction_id INT,
     amount DECIMAL(4,2),
     transaction_date DATETIME DEFAULT NOW()
);
     
     
select *from transactions;

INSERT INTO transactions(transaction_id,amount)
values(1,2.56);

INSERT INTO transactions(transaction_id,amount)
values(2,7.56);

DROP TABLE transactions;



