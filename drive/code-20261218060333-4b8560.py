import sys
from collections import Counter
import re

def main():
    if len(sys.argv) > 1:
        filename = sys.argv[1]
    else:
        filename = "input.txt"

    try:
        with open(filename, 'r', encoding='utf-8') as f:
            text = f.read()
    except FileNotFoundError:
        print(f"Error: File '{filename}' not found.")
        return

    words = re.findall(r'\b\w+\b', text.lower())
    word_counts = Counter(words)
    top_10 = word_counts.most_common(10)

    for word, count in top_10:
        print(f"{word}: {count}")

if __name__ == '__main__':
    main()
