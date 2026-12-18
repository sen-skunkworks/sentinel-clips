import unittest
from morse import to_morse

class TestMorse(unittest.TestCase):
    def test_single_letters(self):
        self.assertEqual(to_morse('S'), '...')
        self.assertEqual(to_morse('E'), '.')
        self.assertEqual(to_morse('N'), '-.')
        self.assertEqual(to_morse('D'), '-..')
        self.assertEqual(to_morse('P'), '.--.')
        self.assertEqual(to_morse('A'), '.-')
        self.assertEqual(to_morse('Y'), '-.--')
        self.assertEqual(to_morse('O'), '---')
        self.assertEqual(to_morse('T'), '-')

if __name__ == '__main__':
    unittest.main()
