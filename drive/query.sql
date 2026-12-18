SELECT 
    customer_id,
    COUNT(*) AS jan_feb_orders,
    SUM(amount) AS jan_feb_total
FROM orders
WHERE order_date >= '2026-01-01' AND order_date < '2026-03-01'
GROUP BY customer_id
HAVING SUM(CASE WHEN order_date >= '2026-01-01' AND order_date < '2026-02-01' THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN order_date >= '2026-02-01' AND order_date < '2026-03-01' THEN 1 ELSE 0 END) > 0
   AND SUM(CASE WHEN order_date >= '2026-03-01' AND order_date < '2026-04-01' THEN 1 ELSE 0 END) = 0
ORDER BY customer_id;
