USE BikeStores_DWH;
GO

-- Drop existing silver tables if they exist
IF OBJECT_ID('silver.clean_categories','U') IS NOT NULL DROP TABLE silver.clean_categories;
IF OBJECT_ID('silver.clean_brands','U') IS NOT NULL DROP TABLE silver.clean_brands;
IF OBJECT_ID('silver.clean_products','U') IS NOT NULL DROP TABLE silver.clean_products;
IF OBJECT_ID('silver.clean_customers','U') IS NOT NULL DROP TABLE silver.clean_customers;
IF OBJECT_ID('silver.clean_stores','U') IS NOT NULL DROP TABLE silver.clean_stores;
IF OBJECT_ID('silver.clean_staffs','U') IS NOT NULL DROP TABLE silver.clean_staffs;
IF OBJECT_ID('silver.clean_orders','U') IS NOT NULL DROP TABLE silver.clean_orders;
IF OBJECT_ID('silver.clean_order_items','U') IS NOT NULL DROP TABLE silver.clean_order_items;
IF OBJECT_ID('silver.clean_stocks','U') IS NOT NULL DROP TABLE silver.clean_stocks;
GO

-- ================================================================
-- Categories
-- ================================================================
CREATE TABLE silver.clean_categories
(
    category_id INT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
   
);

-- ================================================================
-- Brands
-- ================================================================
CREATE TABLE silver.clean_brands
(
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(255) NOT NULL,
  
);

-- ================================================================
-- Products
-- ================================================================
CREATE TABLE silver.clean_products
(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    brand_id INT,
    category_id INT,
    model_year SMALLINT CHECK (model_year BETWEEN 1900 AND YEAR(GETDATE())),
    list_price DECIMAL(10,2) CHECK (list_price >= 0),

);

-- ================================================================
-- Customers
-- ================================================================
CREATE TABLE silver.clean_customers
(
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    phone VARCHAR(25),
    email VARCHAR(255),
    street VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(25),
    zip_code VARCHAR(10),
  
);

-- ================================================================
-- Stores
-- ================================================================
CREATE TABLE silver.clean_stores
(
    store_id INT PRIMARY KEY,
    store_name VARCHAR(255),
    phone VARCHAR(25),
    email VARCHAR(255),
    street VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(10),
    zip_code VARCHAR(10),
  
);

-- ================================================================
-- Staffs
-- ================================================================
CREATE TABLE silver.clean_staffs
(
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255),
    phone VARCHAR(25),
    active varchar(20),
    store_id INT,
    manager_id varchar(30),
  
);

-- ================================================================
-- Orders
-- ================================================================
CREATE TABLE silver.clean_orders
(
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_status varchar (20),
    order_date DATE,
    required_date DATE,
    shipped_date DATE,
    store_id INT,
    staff_id INT,

);

-- ================================================================
-- Order Items
-- ================================================================
CREATE TABLE silver.clean_order_items
(
    order_id INT,
    item_id INT,
    product_id INT,
    quantity INT CHECK (quantity >= 0),
    list_price DECIMAL(10,2) CHECK (list_price >= 0),
    discount DECIMAL(4,2) CHECK (discount BETWEEN 0 AND 1),

    PRIMARY KEY(order_id,item_id)
);

-- ================================================================
-- Stocks
-- ================================================================
CREATE TABLE silver.clean_stocks
(
    store_id INT,
    product_id INT,
    quantity INT CHECK (quantity >= 0),
  
    PRIMARY KEY(store_id, product_id)
);
GO
