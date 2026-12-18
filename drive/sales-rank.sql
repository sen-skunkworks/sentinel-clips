SELECT 
    region,
    rep,
    amount,
    DENSE_RANK() OVER (PARTITION BY region ORDER BY amount DESC) AS region_rank,
    SUM(amount) OVER (PARTITION BY region) AS region_total,
    ROUND(100.0 * amount / SUM(amount) OVER (PARTITION BY region), 1) AS pct_of_region
FROM 
    sales
ORDER BY 
    region,
    region_rank,
    rep;
