import unittest
from email_extractor import extract_emails

class TestEmailExtractor(unittest.TestCase):
    def test_valid_emails(self):
        text = "Valid: user@example.com, name.surname+tag@sub.domain.co.uk, a-b@c.org"
        expected = ["user@example.com", "name.surname+tag@sub.domain.co.uk", "a-b@c.org"]
        self.assertEqual(extract_emails(text), expected)

    def test_invalid_leading_dot(self):
        text = "Invalid: .dot@example.com"
        self.assertEqual(extract_emails(text), [])

    def test_invalid_short_tld_or_domain(self):
        text = "Invalid: a@b, x@@y.com"
        self.assertEqual(extract_emails(text), [])

if __name__ == '__main__':
    unittest.main()
