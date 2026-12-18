def letter_profile(s):
    vowels = consonants = digits = 0
    for ch in s:
        if ch.isdigit():
            digits += 1
        elif ch.isalpha():
            lower = ch.lower()
            if lower in 'aeiou':
                vowels += 1
            else:
                consonants += 1
    return (vowels, consonants, digits)

if __name__ == "__main__":
    print(letter_profile('Queue 123'))
    print(letter_profile('rhythm'))
    print(letter_profile('AEIOU xyz 9'))
