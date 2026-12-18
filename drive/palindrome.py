def is_palindrome(s):
    filtered = ''.join(c for c in s if c.isalnum()).lower()
    return filtered == filtered[::-1]

if __name__ == "__main__":
    print(is_palindrome('Racecar'))
    print(is_palindrome('hello'))
    print(is_palindrome('A man, a plan, a canal: Panama'))
