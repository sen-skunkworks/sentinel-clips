import unittest
from stats import mean, median

class TestStats(unittest.TestCase):
    def test_mean(self):
        self.assertEqual(mean([10, 15, 16, 31]), 18.0)
        self.assertEqual(mean([1, 2, 3, 4, 5]), 3.0)
        self.assertEqual(mean([]), 0)

    def test_median(self):
        self.assertEqual(median([10, 15, 16, 31]), 15.5)
        self.assertEqual(median([1, 3, 2]), 2.0)
        self.assertEqual(median([]), 0)

if __name__ == "__main__":
    unittest.main()
