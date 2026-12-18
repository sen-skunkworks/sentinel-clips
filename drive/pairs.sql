SELECT
  T1.product AS product_a,
  T2.product AS product_b,
  COUNT(DISTINCT T1.order_id) AS times_together
FROM order_items AS T1
JOIN order_items AS T2
  ON T1.order_id = T2.order_id
WHERE
  T1.product < T2.product
GROUP BY
  T1.product,
  T2.product
HAVING
  COUNT(DISTINCT T1.order_id) >= 2
ORDER BY
  times_together DESC,
  product_a ASC,
  product_b ASC;
