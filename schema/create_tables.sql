-- 1. Dimension Tables (Must be created first)

-- Date Dimension
CREATE TABLE Date (
    date_key INT PRIMARY KEY,
    full_date DATE,
    year INT,
    quarter INT,
    month INT,
    day INT
);

-- Product Dimension
CREATE TABLE Product (
    product_key INT PRIMARY KEY,
    product_name VARCHAR(255),
    model_year INT,
    brand_name VARCHAR(255),
    category_name VARCHAR(255),
    list_price DECIMAL(10,2)
);

-- Customer Dimension
CREATE TABLE Customer (
    customer_key INT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    phone VARCHAR(25),
    email VARCHAR(255),
    street VARCHAR(255),
    city VARCHAR(255),
    state VARCHAR(50),
    zip_code VARCHAR(10)
);

-- Staff Dimension
CREATE TABLE Staff (
    staff_key INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(255),
    phone VARCHAR(25)
);

-- Store Dimension
CREATE TABLE Store (
    store_key INT PRIMARY KEY,
    store_name VARCHAR(255),
    phone VARCHAR(25),
    email VARCHAR(255),
    street VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    zip_code VARCHAR(10)
);

-- 2. Fact Table (Created Last)
CREATE TABLE Sales (
    order_id INT,
    item_id INT,
    date_key INT REFERENCES Date(date_key),
    customer_key INT REFERENCES Customer(customer_key),
    product_key INT REFERENCES Product(product_key),
    store_key INT REFERENCES Store(store_key),
    staff_key INT REFERENCES Staff(staff_key),
    quantity INT,
    list_price DECIMAL(10,2),
    discount DECIMAL(5,4),
    total_sale_amt DECIMAL(12,2),
    PRIMARY KEY (order_id, item_id)
);