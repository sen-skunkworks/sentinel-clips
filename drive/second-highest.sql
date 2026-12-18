SELECT dept, MAX(salary) AS salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees e2
    WHERE e2.dept = employees.dept
)
GROUP BY dept
HAVING COUNT(DISTINCT salary) >= 2
ORDER BY dept ASC;
