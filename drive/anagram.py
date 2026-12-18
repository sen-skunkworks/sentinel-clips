def is_anagram(a, b):
    a_clean = a.lower().replace(' ', '')
    b_clean = b.lower().replace(' ', '')
    return sorted(a_clean) == sorted(b_clean)

if __name__ == '__main__':
    print(is_anagram('listen', 'silent'))
    print(is_anagram('hello', 'world'))
    print(is_anagram('Dormitory', 'dirty room'))
