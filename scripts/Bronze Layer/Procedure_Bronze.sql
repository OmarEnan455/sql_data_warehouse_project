/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from CSV files to bronze tables.

Parameters:
    None.
    This stored procedure does not accept any parameters or return any values.
Path Configuration / Note:
    Update the hardcoded file paths in the `FROM` clause of each `BULK INSERT`
    statement to match the local directory of your `datasets/` folder
    (e.g., 'C:\...\sql-data-warehouse-project\datasets\').
    Ensure the SQL Server service account has read permissions to that folder.
Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
    BEGIN
        BEGIN TRY
            DECLARE @start_date DATETIME, @end_date DATETIME, @f_strat DATETIME, @l_end DATETIME;
            SET @f_strat = GETDATE();

            PRINT '===================================================';
            PRINT 'Loading The Row Data';
            PRINT '===================================================';

            PRINT '----------------------------------------------------';
            PRINT 'Loading The CRM Tables';
            PRINT '----------------------------------------------------';

            -- 1. crm_cust_info
            SET @start_date = GETDATE();
            PRINT '>>Truncating Table : bronze.crm_cust_info ';
            TRUNCATE TABLE bronze.crm_cust_info;
            PRINT '>>Inserting  the data in crm_cust_info Table';
            BULK INSERT bronze.crm_cust_info
            FROM 'C:\Users\mosta\OneDrive\Desktop\Data Warehouse\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
            WITH (
                FIRSTROW        = 2,
                FIELDTERMINATOR = ',',
                ROWTERMINATOR   = '0x0a',
                TABLOCK
            );
            SET @end_date = GETDATE();
            PRINT '>>Time It take :' + CAST(DATEDIFF(SECOND, @start_date, @end_date) AS VARCHAR(20)) + 'Seconde';
            PRINT '---------------------------------------------------';

            -- 2. crm_prd_info
            SET @start_date = GETDATE();
            PRINT '>>Truncating Table : bronze.crm_prd_info ';
            TRUNCATE TABLE bronze.crm_prd_info;
            PRINT '>>Inserting  the data in bronze.crm_prd_info';
            BULK INSERT bronze.crm_prd_info
            FROM 'C:\Users\mosta\OneDrive\Desktop\Data Warehouse\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
            WITH (
                FIRSTROW        = 2,
                FIELDTERMINATOR = ',',
                ROWTERMINATOR   = '0x0a',
                TABLOCK
            );
            SET @end_date = GETDATE();
            PRINT '>>Time It take :' + CAST(DATEDIFF(SECOND, @start_date, @end_date) AS VARCHAR(20)) + 'Seconde';
            PRINT '---------------------------------------------------';

            -- 3. crm_sales_details
            SET @start_date = GETDATE();
            PRINT '>>Truncating Table : bronze.crm_sales_details ';
            TRUNCATE TABLE bronze.crm_sales_details;
            PRINT '>>Inserting  the data in bronze.crm_sales_details';
            BULK INSERT bronze.crm_sales_details
            FROM 'C:\Users\mosta\OneDrive\Desktop\Data Warehouse\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
            WITH (
                FIRSTROW        = 2,
                FIELDTERMINATOR = ',',
                ROWTERMINATOR   = '0x0a',
                TABLOCK
            );
            SET @end_date = GETDATE();
            PRINT '>>Time It take :' + CAST(DATEDIFF(SECOND, @start_date, @end_date) AS VARCHAR(20)) + 'Seconde';
            PRINT '---------------------------------------------------';

            -- ----------------------------------------------------------------------------
            -- 2. Inserting ERP Source Tables
            -- ----------------------------------------------------------------------------
            PRINT '----------------------------------------------------';
            PRINT 'Loading The ERP Tables';
            PRINT '----------------------------------------------------';

            -- 4. erp_cust_az12
            SET @start_date = GETDATE();
            PRINT '>>Truncating Table : bronze.erp_cust_az12 ';
            TRUNCATE TABLE bronze.erp_cust_az12;
            PRINT '>>Inserting  the data in bronze.erp_cust_az12';
            BULK INSERT bronze.erp_cust_az12
            FROM 'C:\Users\mosta\OneDrive\Desktop\Data Warehouse\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
            WITH (
                FIRSTROW        = 2,
                FIELDTERMINATOR = ',',
                ROWTERMINATOR   = '0x0a',
                TABLOCK
            );
            SET @end_date = GETDATE();
            PRINT '>>Time It take :' + CAST(DATEDIFF(SECOND, @start_date, @end_date) AS VARCHAR(20)) + 'Seconde';
            PRINT '---------------------------------------------------';

            -- 5. erp_loc_a101
            SET @start_date = GETDATE();
            PRINT '>>Truncating Table : bronze.erp_loc_a101 ';
            TRUNCATE TABLE bronze.erp_loc_a101;
            PRINT '>>Inserting  the data in bronze.erp_loc_a101';
            BULK INSERT bronze.erp_loc_a101
            FROM 'C:\Users\mosta\OneDrive\Desktop\Data Warehouse\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
            WITH (
                FIRSTROW        = 2,
                FIELDTERMINATOR = ',',
                ROWTERMINATOR   = '0x0a',
                TABLOCK
            );
            SET @end_date = GETDATE();
            PRINT '>>Time It take :' + CAST(DATEDIFF(SECOND, @start_date, @end_date) AS VARCHAR(20)) + 'Seconde';
            PRINT '---------------------------------------------------';

            -- 6. erp_px_cat_g1v2
            SET @start_date = GETDATE();
            PRINT '>>Truncating Table : bronze.erp_px_cat_g1v2 ';
            TRUNCATE TABLE bronze.erp_px_cat_g1v2;
            PRINT '>>Inserting  the data in bronze.erp_px_cat_g1v2';
            BULK INSERT bronze.erp_px_cat_g1v2
            FROM 'C:\Users\mosta\OneDrive\Desktop\Data Warehouse\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
            WITH (
                FIRSTROW        = 2,
                FIELDTERMINATOR = ',',
                ROWTERMINATOR   = '0x0a',
                TABLOCK
            );
            SET @end_date = GETDATE();
            PRINT '>>Time It take :' + CAST(DATEDIFF(SECOND, @start_date, @end_date) AS VARCHAR(20)) + 'Seconde';
            PRINT '---------------------------------------------------';

            SET @l_end = GETDATE();
            PRINT 'Total Process Time : ' + CAST(DATEDIFF(SECOND, @f_strat, @l_end) AS VARCHAR(30)) + 'Seconde';
        END TRY

        BEGIN CATCH
            PRINT '============================';
            PRINT 'Ther is Erorr ';
            PRINT 'The Erorr is ' + ERROR_MESSAGE();
            PRINT 'The Erorr Number is ' + CAST(ERROR_NUMBER() AS VARCHAR(20));
            PRINT '============================';
        END CATCH
    END;
