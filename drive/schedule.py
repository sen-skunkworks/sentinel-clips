def schedule(tasks):
    all_deps = set()
    for task, deps in tasks.items():
        all_deps.add(task)
        for dep in deps:
            all_deps.add(dep)
            
    for dep in all_deps:
        if dep not in tasks:
            raise ValueError(f"Unknown dependency: {dep}")
            
    in_degree = {task: 0 for task in tasks}
    graph = {task: [] for task in tasks}
    
    for task, deps in tasks.items():
        for dep in deps:
            graph[dep].append(task)
            in_degree[task] += 1
            
    zero_in_degree = [task for task, deg in in_degree.items() if deg == 0]
    zero_in_degree.sort()
    
    result = []
    
    while zero_in_degree:
        current = zero_in_degree.pop(0)
        result.append(current)
        
        for neighbor in graph[current]:
            in_degree[neighbor] -= 1
            if in_degree[neighbor] == 0:
                zero_in_degree.append(neighbor)
        
        zero_in_degree.sort()
        
    if len(result) != len(tasks):
        raise ValueError("Cycle detected in tasks")
        
    return result

if __name__ == "__main__":
    tasks = {
        "compile": [],
        "docs": [],
        "package": ["compile", "docs"],
        "test": ["compile"],
        "deploy": ["package", "test"]
    }
    print(schedule(tasks))
