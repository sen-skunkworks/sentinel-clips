SELECT c.id, c.name
FROM customers c
WHERE NOT EXISTS (
    SELECT id FROM products
    EXCEPT
    SELECT o.product_id FROM orders o WHERE o.customer_id = c.id
)
AND EXISTS (
    SELECT 1 FROM products
);
