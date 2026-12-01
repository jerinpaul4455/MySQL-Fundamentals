SET AUTOCOMMIT = ON;
-- it is default automatically saves every sql statement

SET AUTOCOMMIT = OFF; 
-- you need to control where to save using COMMIT;

COMMIT;
-- Used to save the changes done in autocommit = off 

ROLLBACK;
-- it is used to take back to the changes before you commit changes 

-- eg: if you off the autocommit and you select the employees and see the table data 
-- but next you delete the table data accidentally but the autocommit is off so with out the commit the delete is not saved 
-- if we use rollback we can see the table data come again /recovered
