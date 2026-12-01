CREATE DATABASE myDB;
-- it is used to create database

use myDB;
-- it is used to use the myDB as the main database schema
-- mySQL is not case sensitive but using uppercase is easy to read

ALTER DATABASE myDB READ ONLY = 1;
-- it is used to only read the database and select the database we cannot modify or do any alter in the datebase and can't even drop the datebase

ALTER DATABASE myDB READ ONLY = 0;
-- it is used to remove the read only mode and we can modify and access the database

DROP DATABASE myDB;
-- it is used to drop (delete) the database