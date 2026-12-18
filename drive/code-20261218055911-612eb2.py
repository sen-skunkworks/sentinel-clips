import re

def slugify(text):
    text = text.lower()
    text = re.sub(r'[^\w\s-]', '', text)
    text = re.sub(r'[\s]+', '-', text)
    text = re.sub(r'-+', '-', text)
    return text.strip('-')

assert slugify("Hello, World!") == "hello-world"
assert slugify("Python 3.x is Awesome---") == "python-3x-is-awesome"
assert slugify("   Multiple    Spaces   ") == "multiple-spaces"
assert slugify("NoPunctuationHere") == "nopunctuationhere"
assert slugify("---Leading and Trailing---") == "leading-and-trailing"

print("All tests passed!")
