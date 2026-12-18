import re

def main():
    text = 'Contact Ana+News@Mail.Example.COM, or bob@sub.domain.co.uk. Bad ones: a@b, x@@y.com, .dot@example.com, plain text, cy@example.com; also ANA+NEWS@mail.example.com again and dee@site.org!'
    
    pattern = r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b'
    
    found = re.findall(pattern, text)
    
    unique_emails = {email.lower() for email in found}
    
    for email in sorted(unique_emails):
        print(email)

if __name__ == '__main__':
    main()
