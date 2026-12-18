import re

def evaluate(expr):
    tokens = tokenize(expr)
    if not tokens:
        raise ValueError("Empty expression")
    result, remaining = parse_expression(tokens)
    if remaining:
        raise ValueError("Unexpected tokens after expression")
    return result

def tokenize(expr):
    tokens = []
    i = 0
    while i < len(expr):
        if expr[i].isspace():
            i += 1
            continue
        if expr[i] in '+-*/()':
            tokens.append(expr[i])
            i += 1
        elif expr[i].isdigit() or expr[i] == '.':
            j = i
            has_digit = False
            if expr[j] == '.':
                if j + 1 < len(expr) and expr[j + 1].isdigit():
                    j += 1
                else:
                    raise ValueError("Invalid number format")
            while j < len(expr) and (expr[j].isdigit() or expr[j] == '.'):
                if expr[j] == '.':
                    if '.' in expr[i:j+1]:
                        raise ValueError("Invalid number format")
                j += 1
            num_str = expr[i:j]
            if num_str == '.' or (num_str.startswith('.') and len(num_str) == 1):
                raise ValueError("Invalid number format")
            if num_str.endswith('.'):
                raise ValueError("Invalid number format")
            try:
                tokens.append(float(num_str))
            except ValueError:
                raise ValueError("Invalid number format")
            i = j
        else:
            raise ValueError(f"Invalid character: {expr[i]}")
    return tokens

def parse_expression(tokens):
    result, tokens = parse_term(tokens)
    while tokens and tokens[0] in ('+', '-'):
        op = tokens[0]
        tokens = tokens[1:]
        right, tokens = parse_term(tokens)
        if op == '+':
            result = result + right
        else:
            result = result - right
    return result, tokens

def parse_term(tokens):
    result, tokens = parse_factor(tokens)
    while tokens and tokens[0] in ('*', '/'):
        op = tokens[0]
        tokens = tokens[1:]
        right, tokens = parse_factor(tokens)
        if op == '*':
            result = result * right
        else:
            if right == 0:
                raise ValueError("Division by zero")
            result = result / right
    return result, tokens

def parse_factor(tokens):
    if not tokens:
        raise ValueError("Unexpected end of expression")
    if tokens[0] == '(':
        tokens = tokens[1:]
        result, tokens = parse_expression(tokens)
        if not tokens or tokens[0] != ')':
            raise ValueError("Missing closing parenthesis")
        tokens = tokens[1:]
        return result, tokens
    elif tokens[0] == '-':
        tokens = tokens[1:]
        result, tokens = parse_factor(tokens)
        return -result, tokens
    elif tokens[0] == '+':
        tokens = tokens[1:]
