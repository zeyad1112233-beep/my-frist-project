USE BikeStores_DWH;
GO

CREATE OR ALTER PROCEDURE silver.load_all
AS
BEGIN
    -- Categories
    TRUNCATE TABLE silver.clean_categories;
    INSERT INTO silver.clean_categories
    (
        category_id,
        category_name
    )
    SELECT 
        category_id,
       category_name
    FROM bronze.stg_categories;

    -- Brands
    TRUNCATE TABLE silver.clean_brands;
    INSERT INTO silver.clean_brands
    (
        brand_id,
        brand_name
    )
    SELECT 
        brand_id,
        brand_name
    FROM bronze.stg_brands;

    -- Products
    TRUNCATE TABLE silver.clean_products;
    INSERT INTO silver.clean_products
    (
        product_id,
        product_name,
        brand_id,
        category_id,
        model_year,
        list_price
    )
    SELECT 
        product_id,
        product_name,
        brand_id,
        category_id,
        model_year,
        list_price
    FROM bronze.stg_products;

    -- Customers
    TRUNCATE TABLE silver.clean_customers;
    INSERT INTO silver.clean_customers
    (
        customer_id,
        first_name,
        last_name,
        phone,
        email,
        street,
        city,
        state,
        zip_code
    )
    SELECT 
        customer_id,
        first_name,
        last_name,
       ISNULL( phone,'Unknown phone'),
        email ,
        street,
        city,
        state,
        zip_code
    FROM bronze.stg_customers;

    -- Stores
    TRUNCATE TABLE silver.clean_stores;
    INSERT INTO silver.clean_stores
    (
        store_id,
        store_name,
        phone,
        email,
        street,
        city,
        state,
        zip_code
    )
    SELECT 
        store_id,
        store_name,
        phone,
        email,
        street,
        city,
        state,
        zip_code
    FROM bronze.stg_stores;

    -- Staffs
    TRUNCATE TABLE silver.clean_staffs;
    INSERT INTO silver.clean_staffs
    (
        staff_id,
        first_name,
        last_name,
        email,
        phone,
        active,     
        store_id,
        manager_id
    )
    SELECT 
        staff_id,
        first_name,
        last_name,
        email,
        phone,
        CASE 
        WHEN active = 1 THEN 'Active'
        WHEN active = 0 THEN 'Inactive'
        ELSE 'Inactive'
    END AS active,
        store_id,
        ISNULL( CAST (manager_id AS VARCHAR(30)),'nomanger') as  manager_id
    FROM bronze.stg_staffs;

    -- Orders
    TRUNCATE TABLE silver.clean_orders;
    INSERT INTO silver.clean_orders
    (
        order_id,
        customer_id,
        order_status,
        order_date,
        required_date,
        shipped_date,
        store_id,
        staff_id
    )
    SELECT 
        order_id,
        customer_id,
         CASE 
        WHEN order_status = 1 THEN 'Pending'
        WHEN order_status = 2 THEN 'Processing'
        WHEN order_status = 3 THEN 'Rejected'
        WHEN order_status = 4 THEN 'Completed'
        ELSE 'Pending'
    END AS order_status,
        order_date,
        required_date,
        shipped_date,
        store_id,
        staff_id
    FROM bronze.stg_orders;

    -- Order Items
    TRUNCATE TABLE silver.clean_order_items;
    INSERT INTO silver.clean_order_items
    (
        order_id,
        item_id,
        product_id,
        quantity,
        list_price,
        discount
    )
    SELECT 
        order_id,
        item_id,
        product_id,
  quantity ,
         list_price ,
        discount 
    FROM bronze.stg_order_items;

    -- Stocks
    TRUNCATE TABLE silver.clean_stocks;
    INSERT INTO silver.clean_stocks
    (
        store_id,
        product_id,
        quantity
    )
    SELECT 
        store_id,
        product_id,
        CASE WHEN quantity < 0 THEN 0 ELSE quantity END
    FROM bronze.stg_stocks;
END
GO

-- Run
EXEC silver.load_all;

-- Check data
SELECT TOP 10 * FROM silver.clean_staffs;
SELECT TOP 10 * FROM silver.clean_customers;
