/*
===============================================================================
Script: init_database.sql
Purpose: Recreates the DataWarehouse database on SQL Server and initializes
         the bronze, silver, and gold schemas for the Medallion Architecture.
Note:    Destructive operation — back up existing data before running.
===============================================================================
*/

--- Creating Data Base
USE master;
GO

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = N'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

--- Creating SCHEMA (Layers)
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
