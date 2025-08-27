USE BikeStores_DWH;

GO

CREATE OR ALTER PROCEDURE bronze.validate_data
AS
BEGIN
    -------------------------------------------------
    -- Categories
    -------------------------------------------------
    -- Nulls / Invalid
    SELECT * 
    FROM bronze.stg_categories
    WHERE category_id IS NULL 
       OR category_name IS NULL;

    -- Duplicates
    SELECT category_id, COUNT(*) AS dup_count
    FROM bronze.stg_categories
    GROUP BY category_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Brands
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_brands
    WHERE brand_id IS NULL 
       OR brand_name IS NULL;

    SELECT brand_id, COUNT(*) AS dup_count
    FROM bronze.stg_brands
    GROUP BY brand_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Products
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_products
    WHERE product_id IS NULL
       OR product_name IS NULL
       OR ISNUMERIC(model_year) = 0   
       OR list_price < 0;

    SELECT product_id, COUNT(*) AS dup_count
    FROM bronze.stg_products
    GROUP BY product_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Customers
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_customers
    WHERE customer_id IS NULL
       OR email NOT LIKE '%@%'
       OR phone IS NULL;

    SELECT customer_id, COUNT(*) AS dup_count
    FROM bronze.stg_customers
    GROUP BY customer_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Stores
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_stores
    WHERE store_id IS NULL
       OR store_name IS NULL
       OR email NOT LIKE '%@%';

    SELECT store_id, COUNT(*) AS dup_count
    FROM bronze.stg_stores
    GROUP BY store_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Staffs
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_staffs
    WHERE staff_id IS NULL
       OR active NOT IN ('Active','Inactive')
       OR email NOT LIKE '%@%'
       OR manager_id IS NULL;

    SELECT staff_id, COUNT(*) AS dup_count
    FROM bronze.stg_staffs
    GROUP BY staff_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Orders
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_orders
    WHERE order_id IS NULL
       OR order_status NOT IN ('Pending','Processing','Rejected','Completed');

    SELECT order_id, COUNT(*) AS dup_count
    FROM bronze.stg_orders
    GROUP BY order_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Order Items
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_order_items
    WHERE quantity < 0
       OR list_price < 0
       OR discount NOT BETWEEN 0 AND 1;

    SELECT order_id, item_id, COUNT(*) AS dup_count
    FROM bronze.stg_order_items
    GROUP BY order_id, item_id
    HAVING COUNT(*) > 1;

    -------------------------------------------------
    -- Stocks
    -------------------------------------------------
    SELECT * 
    FROM bronze.stg_stocks
    WHERE quantity < 0;

    SELECT store_id, product_id, COUNT(*) AS dup_count
    FROM bronze.stg_stocks
    GROUP BY store_id, product_id
    HAVING COUNT(*) > 1;
END;
GO

-- Run Validation
EXEC bronze.validate_data;
