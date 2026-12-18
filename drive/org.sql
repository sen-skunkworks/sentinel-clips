WITH RECURSIVE employee_tree(id, name, manager_id, depth, path) AS (
    SELECT 
        id, 
        name, 
        manager_id, 
        0 AS depth, 
        name AS path
    FROM employees
    WHERE manager_id IS NULL
    
    UNION ALL
    
    SELECT 
        e.id, 
        e.name, 
        e.manager_id, 
        et.depth + 1, 
        et.path || '>' || e.name
    FROM employees e
    JOIN employee_tree et ON e.manager_id = et.id
)
SELECT name, depth, path
FROM employee_tree
ORDER BY path;
