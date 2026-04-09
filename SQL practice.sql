SELECT COUNT(*) FROM dunnhumby.transaction_data;

use dunnhumby;

#create table transaction_dup LIKE transaction_data;
#INSERT INTO transaction_dup SELECT * FROM transaction_data LIMIT 100;
SELECT * FROM transaction_dup;
SELECT COUNT(*) FROM transaction_dup; 

#Finding duplicates #Keep BASKET_ID as primary key
select BASKET_ID, COUNT(*) from transaction_dup group by BASKET_ID;
select BASKET_ID, COUNT(*) from transaction_dup group by BASKET_ID HAVING COUNT(*)>1;

#Row number to catch duplicates and eliminate them
SELECT BASKET_ID, PRODUCT_ID, ROW_NUMBER() OVER (PARTITION BY BASKET_ID) AS row_num
FROM transaction_dup;

WITH CTE AS (
SELECT BASKET_ID, PRODUCT_ID, ROW_NUMBER() OVER (PARTITION BY BASKET_ID) AS row_num
FROM transaction_dup
)
SELECT * FROM CTE WHERE row_num>1;

#getting common records from two tables
SELECT * FROM transaction_data
INTERSECT
SELECT * FROM transaction_dup; #intersect is not supported by MySQL, only by PostgreSQL and Oracle

#retreive the last 10 records
select * from transaction_dup 
order by BASKET_ID DESC
LIMIT 10;

#select data for store 288
SELECT * FROM TRANSACTION_DUP WHERE STORE_ID = 288;

#To get all records in XML format
SELECT BASKET_ID, PRODUCT_ID FROM TRANSACTION_DUP
FOR XML AUTO; #Only works in SQL Server and SAP SQL

