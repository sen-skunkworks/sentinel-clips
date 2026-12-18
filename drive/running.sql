SELECT 
    id,
    sale_date,
    amount,
    SUM(amount) OVER (
        ORDER BY sale_date, id 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM sales
ORDER BY sale_date, id;
