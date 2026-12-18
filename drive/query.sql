SELECT 
    customer_id,
    SUM(CASE WHEN order_date >= '2026-01-01' AND order_date < '2026-03-01' THEN 1 ELSE 0 END) AS jan_feb_count,
    SUM(CASE WHEN order_date >= '2026-01-01' AND order_date < '2026-03-01' THEN amount ELSE 0 END) AS jan_feb_total
FROM 
    orders
GROUP BY 
    customer_id
HAVING 
    SUM(CASE WHEN order_date >= '2026-01-01' AND order_date < '2026-02-01' THEN 1 ELSE 0 END) > 0
    AND SUM(CASE WHEN order_date >= '2026-02-01' AND order_date < '2026-03-01' THEN 1 ELSE 0 END) > 0
    AND NOT EXISTS (
        SELECT 1 
        FROM orders AS o_march
        WHERE o_march.customer_id = orders.customer_id 
          AND o_march.order_date >= '2026-03-01' 
          AND o_march.order_date < '2026-04-01'
    )
ORDER BY 
    customer_id;
