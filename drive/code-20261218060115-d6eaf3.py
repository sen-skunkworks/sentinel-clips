# stats.py
def mean(numbers):
    if not numbers:
        return 0
    return sum(numbers) / len(numbers)

def median(numbers):
    if not numbers:
        return 0
    sorted_nums = sorted(numbers)
    n = len(sorted_nums)
    mid = n // 2
    if n % 2 == 0:
        return (sorted_nums[mid - 1] + sorted_nums[mid]) / 2
    else:
        return sorted_nums[mid]

# main.py
from stats import mean, median

def main():
    data = [4, 8, 15, 16, 23, 42]
    print(f"Mean: {mean(data)}")
    print(f"Median: {median(data)}")

if __name__ == "__main__":
    main()

# test_stats.py
import unittest
from stats import mean, median

class TestStats(unittest.TestCase):
    def test_mean(self):
        self.assertEqual(mean([4, 8, 15, 16, 23, 42]), 18.0)
        self.assertEqual(mean([1, 2, 3]), 2.0)

    def test_median(self):
        self.assertEqual(median([4, 8, 15, 16, 23, 42]), 15.5)
        self.assertEqual(median([1, 3, 2]), 2)

if __name__ == "__main__":
    unittest.main()
