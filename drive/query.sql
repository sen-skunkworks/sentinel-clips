SELECT 
    department,
    COUNT(*) AS headcount,
    ROUND(AVG(salary), 2) AS avg_salary
FROM 
    employees
GROUP BY 
    department
HAVING 
    COUNT(*) >= 3 
    AND AVG(salary) > (SELECT AVG(salary) FROM employees)
ORDER BY 
    avg_salary DESC,
    department ASC;
