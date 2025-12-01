SELECT
    c.state,
    COUNT(DISTINCT s.order_id) as total_orders,
    SUM(s.total_sale_amt) as total_revenue
FROM Sales s
JOIN Customer c ON s.customer_key = c.customer_key
GROUP BY c.state
ORDER BY total_revenue DESC;