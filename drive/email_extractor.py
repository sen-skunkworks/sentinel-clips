import re

EMAIL_REGEX = re.compile(
    r'\b(?<!\.)'
    r'[a-zA-Z0-9._%+-]+'
    r'@'
    r'[a-zA-Z0-9.-]+'
    r'\.'
    r'[a-zA-Z]{2,}'
)

def extract_emails(text):
    return EMAIL_REGEX.findall(text)

if __name__ == '__main__':
    sample_text = (
        "Valid: test@example.com, user.name+tag@sub.domain.org, "
        "another_user@mail.co.uk. "
        "Invalid: .dot@example.com, a@b, x@@y.com, plain text."
    )
    
    extracted = extract_emails(sample_text)
    print("Extracted emails:", extracted)
