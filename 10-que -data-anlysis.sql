USE BikeStores_DWH;
GO
    -------------------------------------------------
    -- 1. Top 5 Customers by Spending
    -------------------------------------------------
    SELECT TOP 5 
        c.customer_name,
        SUM(o.quantity * o.list_price * (1 - o.discount)) AS total_spent
    FROM gold.fact_orders o
    JOIN gold.dim_customers c ON o.customer_key = c.customer_key
    GROUP BY c.customer_name
    ORDER BY total_spent DESC;

    -------------------------------------------------
    -- 2. Sales by Store
    -------------------------------------------------
    SELECT 
        s.store_name,
        SUM(o.quantity * o.list_price * (1 - o.discount)) AS total_sales
    FROM gold.fact_orders o
    JOIN gold.dim_stores s ON o.store_key = s.store_key
    GROUP BY s.store_name
    ORDER BY total_sales DESC;

    -------------------------------------------------
    -- 3. Units Sold by Brand
    -------------------------------------------------
    SELECT
        p.brand_name,
        SUM(o.quantity) AS total_units_sold
    FROM gold.fact_orders o
    JOIN gold.dim_products p ON o.product_key = p.product_key
    GROUP BY p.brand_name
    ORDER BY total_units_sold DESC;




    --  -----------------------------------------------
 /*   -- 4. Low Stock Products (<2)
    -------------------------------------------------*/
    SELECT 
        p.product_name,
        s.store_name,
        st.quantity AS stock_left
    FROM gold.fact_stocks st
    JOIN gold.dim_products p ON st.product_key = p.product_key
    JOIN gold.dim_stores s ON st.store_key = s.store_key
    WHERE st.quantity < 2
    ORDER BY st.quantity ASC, store_name

    -------------------------------------------------
    -- 5. Average Sales per Year
    -------------------------------------------------
    SELECT 
        YEAR(o.order_date) AS order_year,
        AVG(o.quantity * o.list_price * (1 - o.discount)) AS avg_sales
    FROM gold.fact_orders o
    GROUP BY YEAR(o.order_date)
    ORDER BY order_year;

    -------------------------------------------------
    -- 6. Top 5 Products Overall
    -------------------------------------------------
    SELECT TOP 5 
        p.product_name,
        SUM(o.quantity) AS total_sold
    FROM gold.fact_orders o
    JOIN gold.dim_products p ON o.product_key = p.product_key
    GROUP BY p.product_name
    ORDER BY total_sold DESC;

    

    -------------------------------------------------
    -- 7. Sales by Category
    -------------------------------------------------
    SELECT 
        p.category_name,
        SUM(o.quantity * o.list_price * (1 - o.discount)) AS total_sales
    FROM gold.fact_orders o
    JOIN gold.dim_products p ON o.product_key = p.product_key
    GROUP BY p.category_name
    ORDER BY total_sales DESC;

    -------------------------------------------------
    --  8.Monthly Sales Trend
    -------------------------------------------------
    SELECT 
        YEAR(o.order_date) AS order_year,
        MONTH(o.order_date) AS order_month,
        SUM(o.quantity * o.list_price * (1 - o.discount)) AS monthly_sales
    FROM gold.fact_orders o
    GROUP BY YEAR(o.order_date), MONTH(o.order_date)
    ORDER BY order_year, order_month;
    -- outlier value in month   6