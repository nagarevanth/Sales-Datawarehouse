SELECT
    p.category_name,
    ROUND(AVG(s.discount) * 100, 2) as avg_discount_pct,
    SUM(s.quantity) as total_units_sold,
    SUM(s.total_sale_amt) as total_revenue
FROM Sales s
JOIN Product p ON s.product_key = p.product_key
GROUP BY p.category_name
ORDER BY total_revenue DESC;