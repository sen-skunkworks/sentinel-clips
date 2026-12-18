def caesar(text, shift):
    result = []
    for char in text:
        if char.isalpha():
            base = ord('A') if char.isupper() else ord('a')
            shifted = (ord(char) - base + shift) % 26 + base
            result.append(chr(shifted))
        else:
            result.append(char)
    return ''.join(result)

if __name__ == "__main__":
    print(caesar('abc', 2))
    print(caesar('Xyz!', 3))
    print(caesar('Hello', 0))
