-- Stored procedure = is prepared sql code that you can save 
-- great if there's a query that you write often
-- reduce network traffic
-- inncrease performance
-- secure, admin can grant permission to use
-- increase memory usage of every connection

SELECT *FROM customer;

DELIMITER $$
CREATE PROCEDURE get_customer()
BEGIN
	SELECT *FROM customer;
END $$
DELIMITER ;

CALL get_customer();

DROP PROCEDURE get_customer;

CALL get_procedure();

DELIMITER $$
CREATE PROCEDURE find_customer(IN id int )
BEGIN
	SELECT *FROM customer
    WHERE customer_id=id;
END $$
DELIMITER ;

CALL find_customer(1);

CALL find_customer(2);

CALL find_customer(3);

DROP PROCEDURE find_customer;

DELIMITER $$
CREATE PROCEDURE find_customer(IN f_name VARCHAR(50), IN l_name VARCHAR(50))

BEGIN
	SELECT *FROM customer
    WHERE first_name = f_name AND last_name = l_name;
END $$
DELIMITER ;

CALL find_customer("larry","lobster");



