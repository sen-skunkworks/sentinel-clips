import sys
from collections import Counter
import re

def count_words(file_path):
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            text = f.read().lower()
            words = re.findall(r'\b\w+\b', text)
            word_counts = Counter(words)
            top_10 = word_counts.most_common(10)
            for word, count in top_10:
                print(f"{word}: {count}")
    except FileNotFoundError:
        print(f"Error: File '{file_path}' not found.")

if __name__ == "__main__":
    path = sys.argv[1] if len(sys.argv) > 1 else "sample.txt"
    count_words(path)
