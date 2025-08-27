USE BikeStores_DWH;
GO

CREATE OR ALTER PROCEDURE gold.load_all
AS
BEGIN
    -------------------------------------------------
    -- Load Customers Dimension
    -------------------------------------------------
    TRUNCATE TABLE gold.dim_customers;
    INSERT INTO gold.dim_customers (customer_id, customer_name, phone, email, location)
    SELECT customer_id, first_name + ' ' + last_name, phone, email, city + ', ' + state
    FROM silver.clean_customers;

    -------------------------------------------------
    -- Load Products Dimension
    -------------------------------------------------
    TRUNCATE TABLE gold.dim_products;
    INSERT INTO gold.dim_products (product_id, product_name, brand_name, category_name, model_year, list_price)
    SELECT p.product_id, p.product_name, b.brand_name, c.category_name, p.model_year, p.list_price
    FROM silver.clean_products p
    JOIN silver.clean_brands b ON p.brand_id = b.brand_id
    JOIN silver.clean_categories c ON p.category_id = c.category_id;

    -------------------------------------------------
    -- Load Stores Dimension
    -------------------------------------------------
    TRUNCATE TABLE gold.dim_stores;
    INSERT INTO gold.dim_stores (store_id, store_name, phone, email, location)
    SELECT store_id, store_name, phone, email, city + ', ' + state
    FROM silver.clean_stores;

    -------------------------------------------------
    -- Load Staffs Dimension
    -------------------------------------------------
    TRUNCATE TABLE gold.dim_staffs;
    INSERT INTO gold.dim_staffs (staff_id, staff_name, email, phone, active, manager_id, store_id)
    SELECT staff_id, first_name + ' ' + last_name, email, phone, active, manager_id, store_id
    FROM silver.clean_staffs;

    -------------------------------------------------
    -- Load Orders Fact (Orders + Order_Items)
    -------------------------------------------------
    TRUNCATE TABLE gold.fact_orders;
    INSERT INTO gold.fact_orders (order_id, customer_key, store_key, staff_key, product_key, order_status, order_date, required_date, shipped_date, quantity, list_price, discount)
    SELECT 
        o.order_id,
        c.customer_key,
        s.store_key,
        st.staff_key,
        p.product_key,
        o.order_status,
        o.order_date,
        o.required_date,
        o.shipped_date,
        oi.quantity,
        oi.list_price,
        oi.discount
    FROM silver.clean_orders o
    LEFT JOIN silver.clean_order_items oi ON o.order_id = oi.order_id
    LEFT JOIN gold.dim_customers c ON o.customer_id = c.customer_id
    LEFT JOIN gold.dim_stores s ON o.store_id = s.store_id
    LEFT JOIN gold.dim_staffs st ON o.staff_id = st.staff_id
    LEFT JOIN gold.dim_products p ON oi.product_id = p.product_id;

    -------------------------------------------------
    -- Load Stocks Fact
    -------------------------------------------------
    TRUNCATE TABLE gold.fact_stocks;
    INSERT INTO gold.fact_stocks (store_key, product_key, quantity)
    SELECT s.store_key, p.product_key, st.quantity
    FROM silver.clean_stocks st
    LEFT JOIN gold.dim_stores s ON st.store_id = s.store_id
    LEFT JOIN gold.dim_products p ON st.product_id = p.product_id;
END;
GO

-- Run
EXEC gold.load_all;
