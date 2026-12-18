import re

def encode(s: str) -> str:
    if not s:
        return ""
    
    encoded = []
    current_char = s[0]
    count = 1
    
    for char in s[1:]:
        if char == current_char:
            count += 1
        else:
            encoded.append(f"{count}{current_char}")
            current_char = char
            count = 1
    
    encoded.append(f"{count}{current_char}")
    return "".join(encoded)

def decode(s: str) -> str:
    if not s:
        return ""
    
    pattern = re.compile(r'^(\d+)([a-z])$')
    
    i = 0
    decoded = []
    while i < len(s):
        match = re.match(r'(\d+)([a-z])', s[i:])
        if not match:
            raise ValueError("Malformed input")
        
        count_str, char = match.groups()
        
        if count_str.startswith('0'):
            raise ValueError("Malformed input: leading zero")
            
        count = int(count_str)
        decoded.append(char * count)
        i += len(match.group(0))
        
    return "".join(decoded)

if __name__ == "__main__":
    print(encode("aaabbc"))
    print(decode("3a2b1c"))
    print(encode("abc"))
