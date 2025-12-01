INSERT INTO Sales
SELECT
    oi.order_id,
    oi.item_id,
    CAST(strftime(CAST(o.order_date AS DATE), '%Y%m%d') AS INT) AS date_key,
    o.customer_id AS customer_key,
    p.product_key,
    st.store_key,
    s.staff_key,
    oi.quantity,
    oi.list_price,
    oi.discount,
    (oi.quantity * oi.list_price * (1 - oi.discount)) AS total_sale_amt
FROM
    order_items oi
JOIN
    orders o ON oi.order_id = o.order_id
JOIN
    Staff s ON o.staff_id = s.staff_key
JOIN
    Store st ON o.store_id = st.store_key
JOIN
    Product p ON oi.product_id = p.product_key;