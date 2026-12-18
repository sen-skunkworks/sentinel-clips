SELECT c.customer_id, c.name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN products p ON o.product_id = p.id
WHERE (SELECT COUNT(*) FROM products) > 0
GROUP BY c.customer_id, c.name
HAVING COUNT(DISTINCT o.product_id) = (SELECT COUNT(*) FROM products)
ORDER BY c.customer_id;
