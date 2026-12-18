WITH RankedSalaries AS (
    SELECT 
        department,
        salary,
        DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) as rnk
    FROM (
        SELECT DISTINCT department, salary 
        FROM salaries
    ) t
)
SELECT 
    d.department,
    MAX(CASE WHEN rs.rnk = 2 THEN rs.salary ELSE NULL END) AS second_highest_salary
FROM (SELECT DISTINCT department FROM salaries) d
LEFT JOIN RankedSalaries rs ON d.department = rs.department AND rs.rnk = 2
GROUP BY d.department;
