-- INDEX (btree data structure)
-- Indexes are used to find values within a specific column more quickly
-- MySQL normally searches sequentially through a column 
-- the longer the column the more expensive the operation is
-- update takes more time ,select takes less time

select*from transactions;

select*from customer;

show indexes from customer;

CREATE INDEX last_name_idx
ON customer(last_name);

select * from customer
where last_name="puff";

-- index make the last_name to be search fast if we use a large dataset we can see the difference

-- multiple index

CREATE INDEX last_name_first_name_idx
ON customer(last_name,first_name);

show indexes from customer;

ALTER TABLE customer
drop index last_name_idx;

show indexes from customer;

select *from customer 
where last_name = "puff" AND  first_name ="poppy";

-- it use last_name as the first index then the first name 
-- if only the first_name means it will not use the index



