SELECT 
    e.name AS employee,
    e.salary AS salary,
    m.name AS manager,
    m.salary AS manager_salary
FROM 
    employees e
JOIN 
    employees m ON e.manager_id = m.id
WHERE 
    e.salary > m.salary
ORDER BY 
    e.name ASC;
