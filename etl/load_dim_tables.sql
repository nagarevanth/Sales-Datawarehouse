-- Populate Date Dimension from orders
INSERT INTO Date
SELECT 
    CAST(strftime(order_date, '%Y%m%d') AS INT) AS date_key,
    CAST(order_date AS DATE) AS full_date,
    EXTRACT(year FROM order_date) AS year,
    EXTRACT(quarter FROM order_date) AS quarter,
    EXTRACT(month FROM order_date) AS month,
    EXTRACT(day FROM order_date) AS day
FROM (SELECT DISTINCT CAST(order_date AS DATE) as order_date FROM orders);

-- Populate Product Dimension (Joins products, brands, categories)
INSERT INTO Product
SELECT 
    p.product_id,
    p.product_name,
    p.model_year,
    b.brand_name,
    c.category_name,
    p.list_price
FROM products p
JOIN brands b ON b.brand_id = p.brand_id 
JOIN categories c ON c.category_id = p.category_id;

-- Populate Customer Dimension
INSERT INTO Customer
SELECT customer_id, first_name, last_name, phone, email, street, city, state, zip_code
FROM customers;

-- Populate Staff Dimension
INSERT INTO Staff
SELECT staff_id, first_name, last_name, email, phone
FROM staffs;

-- Populate Store Dimension
INSERT INTO Store
SELECT store_id, store_name, phone, email, street, city, state, zip_code
FROM stores;