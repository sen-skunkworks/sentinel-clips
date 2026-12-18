SELECT p.name, p.category, p.price
FROM products p
JOIN (
    SELECT category, MIN(price) AS min_price
    FROM products
    GROUP BY category
) m
  ON p.category = m.category
 AND p.price = m.min_price
ORDER BY p.category ASC, p.name ASC;
