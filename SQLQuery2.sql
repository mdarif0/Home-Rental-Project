create database RentBuyDb;
use RentBuyDb;
CREATE TABLE ContactQueries
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    HouseNo NVARCHAR(50) NULL,
    Email NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20) NULL,
    Address NVARCHAR(255) NULL,
    Message NVARCHAR(MAX) NULL,
    CreatedDate DATETIME DEFAULT GETDATE()
);
-- this query is to see all data 
SELECT * FROM ContactQueries;
-- this is to delete the data from database
DELETE FROM ContactQueries
WHERE Id = 4;
-- this query is to search the data from specific date
select *
FROM ContactQueries
WHERE CAST(CreatedDate AS DATE) = '2025-08-24';

delete 
from ContactQueries  -- if i will run this query it will delete all db;
WHERE CAST(CreatedDate AS DATE) = '2025-08-24';  -- it will delete only specific field data 

TRUNCATE TABLE ContactQueries;  
-- this query is used to delete database as well as id also which is showing alternate

