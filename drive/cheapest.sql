SELECT name, category, price
FROM products
WHERE (category, price) IN (
    SELECT category, MIN(price)
    FROM products
    GROUP BY category
)
ORDER BY category ASC, name ASC;
