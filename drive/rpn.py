def evaluate_rpn(tokens):
    if not tokens:
        raise ValueError("Empty list")
    
    stack = []
    operators = {'+', '-', '*', '/'}
    
    for token in tokens:
        if token in operators:
            if len(stack) < 2:
                raise ValueError("Not enough operands")
            
            b = stack.pop()
            a = stack.pop()
            
            if token == '+':
                stack.append(a + b)
            elif token == '-':
                stack.append(a - b)
            elif token == '*':
                stack.append(a * b)
            elif token == '/':
                if b == 0:
                    raise ValueError("Division by zero")
                stack.append(a / b)
        else:
            try:
                stack.append(float(token))
            except ValueError:
                raise ValueError("Unknown token")
    
    if len(stack) != 1:
        raise ValueError("Leftover operands")
    
    return stack[0]

if __name__ == "__main__":
    print(evaluate_rpn(['2','3','+','4','*']))
    print(evaluate_rpn(['10','4','/']))
    print(evaluate_rpn(['5','3','-','3','-']))
