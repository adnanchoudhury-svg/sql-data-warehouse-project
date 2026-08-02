/*
=====================================================================
Stored Procedure: Load the Bronze Layer (Source -> Bronze)
=====================================================================
The data is loaded into the 'bronze' schema from external CSV files. 
The following actions are performed:
    - Truncate the bronze tables before loading it
    - Uses the 'BULK INSERT' command to load data from CSV files to bronze tables
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
BEGIN 

    PRINT '================================================';
	PRINT 'Loading Bronze Layer';
	PRINT '================================================';

	PRINT '------------------------------------------------';
	PRINT 'Loading CRM Tables';
	PRINT '------------------------------------------------';

    TRUNCATE TABLE bronze.crm_cust_info;
    BULK INSERT bronze.crm_cust_info
    FROM 'C:\Users\adnan\OneDrive\source_crm\cust_info.csv'
    WITH (
	    FIRSTROW = 2,
	    FIELDTERMINATOR = ',',
	    TABLOCK
    );

    TRUNCATE TABLE bronze.crm_prd_info;
    BULK INSERT bronze.crm_prd_info
    FROM 'C:\Users\adnan\OneDrive\source_crm\prd_info.csv'
    WITH (
	    FIRSTROW = 2,
	    FIELDTERMINATOR = ',',
	    TABLOCK
    );

    TRUNCATE TABLE bronze.crm_sales_details;
    BULK INSERT bronze.crm_sales_details
    FROM 'C:\Users\adnan\OneDrive\source_crm\sales_details.csv'
    WITH (
	    FIRSTROW = 2,
	    FIELDTERMINATOR = ',',
	    TABLOCK
    );

    PRINT '------------------------------------------------';
	PRINT 'Loading ERP Tables';
	PRINT '------------------------------------------------';


    TRUNCATE TABLE bronze.erp_loc_a101;
    BULK INSERT bronze.erp_loc_a101
    FROM 'C:\Users\adnan\OneDrive\source_erp\loc_a101.csv'
    WITH (
	    FIRSTROW = 2,
	    FIELDTERMINATOR = ',',
	    TABLOCK
    );

    TRUNCATE TABLE bronze.erp_cust_az12;
    BULK INSERT bronze.erp_cust_az12
    FROM 'C:\Users\adnan\OneDrive\source_erp\cust_az12.csv'
    WITH (
	    FIRSTROW = 2,
	    FIELDTERMINATOR = ',',
	    TABLOCK
    );

    TRUNCATE TABLE bronze.erp_px_cat_g1v2;
    BULK INSERT bronze.erp_px_cat_g1v2
    FROM 'C:\Users\adnan\OneDrive\source_erp\px_cat_g1v2.csv'
    WITH (
	    FIRSTROW = 2,
	    FIELDTERMINATOR = ',',
	    TABLOCK
    );
END;
GO

EXEC bronze.load_bronze;
