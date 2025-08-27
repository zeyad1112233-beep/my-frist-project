USE BikeStores_DWH;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'bronze')
    EXEC('CREATE SCHEMA bronze');
GO

CREATE OR ALTER PROCEDURE bronze.load_all
AS
BEGIN
    -- Categories
  IF OBJECT_ID('bronze.stg_categories','U') IS NOT NULL
    DROP TABLE bronze.stg_categories;

    SELECT * 
    INTO bronze.stg_categories
    FROM BikeStores.production.categories;


    -- Brands
    IF OBJECT_ID('bronze.stg_brands','U') IS NOT NULL
        DROP TABLE bronze.stg_brands;

    SELECT * 
    INTO bronze.stg_brands
    FROM BikeStores.production.brands;


    -- Products
    IF OBJECT_ID('bronze.stg_products','U') IS NOT NULL
        DROP TABLE bronze.stg_products;

    SELECT * 
    INTO bronze.stg_products
    FROM BikeStores.production.products;


    -- Customers
    IF OBJECT_ID('bronze.stg_customers','U') IS NOT NULL
        DROP TABLE bronze.stg_customers;

    SELECT * 
    INTO bronze.stg_customers
    FROM BikeStores.sales.customers;


    -- Stores
    IF OBJECT_ID('bronze.stg_stores','U') IS NOT NULL
        DROP TABLE bronze.stg_stores;

    SELECT * 
    INTO bronze.stg_stores
    FROM BikeStores.sales.stores;


    -- Staffs
IF OBJECT_ID('bronze.stg_staffs','U') IS NOT NULL
    DROP TABLE bronze.stg_staffs;

SELECT 
    staff_id,
    first_name,
    last_name,
    email,
    phone,
   active, 
    store_id,
    manager_id
INTO bronze.stg_staffs
FROM BikeStores.sales.staffs;

    -- Orders
    IF OBJECT_ID('bronze.stg_orders','U') IS NOT NULL
        DROP TABLE bronze.stg_orders;

   SELECT 
    order_id,
    customer_id,
  order_status,   
    order_date,
    required_date,
    shipped_date,
    store_id,
    staff_id
INTO bronze.stg_orders
FROM BikeStores.sales.orders;


    -- Order Items
    IF OBJECT_ID('bronze.stg_order_items','U') IS NOT NULL
        DROP TABLE bronze.stg_order_items;

    SELECT * 
    INTO bronze.stg_order_items
    FROM BikeStores.sales.order_items;


    -- Stocks
    IF OBJECT_ID('bronze.stg_stocks','U') IS NOT NULL
        DROP TABLE bronze.stg_stocks;

    SELECT * 
    INTO bronze.stg_stocks
    FROM BikeStores.production.stocks;
END
GO

-- Run procedure
EXEC bronze.load_all;

SELECT TOP 10 * FROM bronze.stg_staffs;

SELECT TOP 10 * FROM bronze.stg_orders;


USE BikeStores_DWH;
GO



