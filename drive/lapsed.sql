SELECT DISTINCT c.id, c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date < '2026-01-01'
  AND c.id NOT IN (
      SELECT o2.customer_id
      FROM orders o2
      WHERE o2.customer_id IS NOT NULL
        AND o2.order_date >= '2026-01-01'
  )
ORDER BY c.id;
