import sys

def wrap_text(text, width):
    if not text:
        return []
    
    words = text.split(' ')
    lines = []
    current_line = []
    current_length = 0
    
    for word in words:
        word_len = len(word)
        if not current_line:
            current_line.append(word)
            current_length = word_len
        else:
            if current_length + 1 + word_len <= width:
                current_line.append(word)
                current_length += 1 + word_len
            else:
                lines.append(' '.join(current_line))
                current_line = [word]
                current_length = word_len
                
    if current_line:
        lines.append(' '.join(current_line))
        
    return lines

if __name__ == '__main__':
    print(wrap_text('the quick brown fox jumps', 10))
    print(wrap_text('a verylongword here ok', 5))
    print(wrap_text('', 8))
