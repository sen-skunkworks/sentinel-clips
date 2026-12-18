def longest_run(s):
    if not s:
        return 0
    max_length = 1
    current_length = 1
    for i in range(1, len(s)):
        if s[i] == s[i-1]:
            current_length += 1
            if current_length > max_length:
                max_length = current_length
        else:
            current_length = 1
    return max_length

if __name__ == "__main__":
    print(longest_run('aaabbc'))
    print(longest_run('abcd'))
    print(longest_run(''))
