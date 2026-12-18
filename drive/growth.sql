SELECT 
    product,
    month,
    revenue,
    prev_revenue,
    CASE 
        WHEN prev_revenue IS NULL OR prev_revenue = 0 THEN NULL
        ELSE ROUND(100.0 * (revenue - prev_revenue) / prev_revenue, 1)
    END AS growth_pct
FROM (
    SELECT 
        product,
        month,
        revenue,
        LAG(revenue) OVER (PARTITION BY product ORDER BY month) AS prev_revenue
    FROM monthly
)
ORDER BY product, month;
