import re

filenames = [
    "file10.txt",
    "file2.txt",
    "file1.txt",
    "IMG_10.png",
    "IMG_9.png",
    "file20.txt",
    "file3.txt",
]

def natural_key(string):
    return [
        int(text) if text.isdigit() else text.lower()
        for text in re.split(r'(\d+)', string)
    ]

sorted_filenames = sorted(filenames, key=natural_key)

for filename in sorted_filenames:
    print(filename)
