USE BikeStores_DWH;
GO

-------------------------------------------------
-- Drop Gold Tables if exist (Facts first بسبب FK)
-------------------------------------------------
IF OBJECT_ID('gold.fact_orders','U') IS NOT NULL DROP TABLE gold.fact_orders;
IF OBJECT_ID('gold.fact_stocks','U') IS NOT NULL DROP TABLE gold.fact_stocks;
IF OBJECT_ID('gold.dim_staffs','U') IS NOT NULL DROP TABLE gold.dim_staffs;
IF OBJECT_ID('gold.dim_stores','U') IS NOT NULL DROP TABLE gold.dim_stores;
IF OBJECT_ID('gold.dim_products','U') IS NOT NULL DROP TABLE gold.dim_products;
IF OBJECT_ID('gold.dim_customers','U') IS NOT NULL DROP TABLE gold.dim_customers;
GO

-------------------------------------------------
-- Dimensions
-------------------------------------------------

-- Customers Dimension
CREATE TABLE gold.dim_customers
(
    customer_key INT PRIMARY KEY IDENTITY(1,1),
    customer_id INT NOT NULL,
    customer_name VARCHAR(255),
    phone VARCHAR(25),
    email VARCHAR(255),
    location VARCHAR(255)
);

-- Products Dimension
CREATE TABLE gold.dim_products
(
    product_key INT PRIMARY KEY IDENTITY(1,1),
    product_id INT NOT NULL,
    product_name VARCHAR(255),
    brand_name VARCHAR(255),
    category_name VARCHAR(255),
    model_year SMALLINT,
    list_price DECIMAL(10,2)
);

-- Stores Dimension
CREATE TABLE gold.dim_stores
(
    store_key INT PRIMARY KEY IDENTITY(1,1),
    store_id INT NOT NULL,
    store_name VARCHAR(255),
    phone VARCHAR(25),
    email VARCHAR(255),
    location VARCHAR(255)
);

-- Staffs Dimension
CREATE TABLE gold.dim_staffs
(
    staff_key INT PRIMARY KEY IDENTITY(1,1),
    staff_id INT NOT NULL,
    staff_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(25),
    active varchar(10),
    manager_id INT,
    store_id INT
);

-------------------------------------------------
-- Facts
-------------------------------------------------

-- Fact Orders (Merged Orders + Order_Items)
CREATE TABLE gold.fact_orders
(
    order_key INT PRIMARY KEY IDENTITY(1,1),
    order_id INT NOT NULL,
    customer_key INT,
    store_key INT,
    staff_key INT,
    product_key INT,
    order_status varchar(20),
    order_date DATE,
    required_date DATE,
    shipped_date DATE,
    quantity INT,
    list_price DECIMAL(10,2),
    discount DECIMAL(4,2),
    CONSTRAINT FK_fact_orders_customer FOREIGN KEY (customer_key) REFERENCES gold.dim_customers(customer_key),
    CONSTRAINT FK_fact_orders_store FOREIGN KEY (store_key) REFERENCES gold.dim_stores(store_key),
    CONSTRAINT FK_fact_orders_staff FOREIGN KEY (staff_key) REFERENCES gold.dim_staffs(staff_key),
    CONSTRAINT FK_fact_orders_product FOREIGN KEY (product_key) REFERENCES gold.dim_products(product_key)
);

-- Fact Stocks
CREATE TABLE gold.fact_stocks
(
    stock_key INT PRIMARY KEY IDENTITY(1,1),
    store_key INT,
    product_key INT,
    quantity INT,
    CONSTRAINT FK_fact_stocks_store FOREIGN KEY (store_key) REFERENCES gold.dim_stores(store_key),
    CONSTRAINT FK_fact_stocks_product FOREIGN KEY (product_key) REFERENCES gold.dim_products(product_key)
);
GO
