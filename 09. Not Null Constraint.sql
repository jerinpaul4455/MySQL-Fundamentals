CREATE TABLE products(
      products_id INT,
      products_name VARCHAR(30),
      price DECIMAL(4,2) NOT NULL
);
          
-- it will not accept null value in the table 

ALTER  TABLE products
MODIFY price DECIMAL(4,2) NOT NULL;

-- it is used to add the not null constraint after creating the table

INSERT INTO products
VALUES(104,"cookie",NULL);

-- null value is not accepted

INSERT INTO products
VALUES(104,"cookie",0);

-- we can use 0 

