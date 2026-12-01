CREATE TABLE products(
      products_id INT,
      products_name VARCHAR(30) UNIQUE,
      price DECIMAL(4,2)
);

-- unique is used to give unique we can't insert products name same the all have to be unique

CREATE TABLE products(
      products_id INT,
      products_name VARCHAR(30),
      price DECIMAL(4,2)
);

-- if you forgot the unique keyword in the table use 

ALTER TABLE products
ADD CONSTRAINT UNIQUE (products_name);

SELECT *FROM products;

INSERT INTO products
VALUES (100,"hamburger",3.00),(101,"fries",1.00),(102,"soda",1.00),(103,"ice cream",1.00);

INSERT INTO products
VALUES (100,"hamburger",3.00);

-- we get error because duplicate has occured in product_name it is a unique constraint

