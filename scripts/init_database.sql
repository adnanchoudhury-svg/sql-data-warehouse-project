/*
==========================================================
Create Database and Schemas
==========================================================
This Script wil create the new database named 'DataWarehouse'.
We set up three schemas within the database; 'bronze', 'silver', 'gold'. 

*/

USE master;
GO

-- Creating the Data Warehouse -- 

IF DB_ID('DataWarehouse') IS NULL
    CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO


-- Create the Schemas -- 
IF SCHEMA_ID('bronze') IS NULL
    EXEC('CREATE SCHEMA bronze');
GO

IF SCHEMA_ID('silver') IS NULL
    EXEC('CREATE SCHEMA silver');
GO

IF SCHEMA_ID('gold') IS NULL
    EXEC('CREATE SCHEMA gold');
GO
