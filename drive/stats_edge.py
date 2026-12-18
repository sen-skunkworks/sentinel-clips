def is_prime(n):
    if n <= 1:
        return False
    if n <= 3:
        return True
    if n % 2 == 0 or n % 3 == 0:
        return False
    i = 5
    while i * i <= n:
        if n % i == 0 or n % (i + 2) == 0:
            return False
        i += 6
    return True

def median(values):
    if not values:
        raise ValueError("Cannot find median of empty list")
    sorted_vals = sorted(values)
    n = len(sorted_vals)
    mid = n // 2
    if n % 2 == 1:
        return sorted_vals[mid]
    else:
        return (sorted_vals[mid - 1] + sorted_vals[mid]) / 2.0

def modes(values):
    if not values:
        return []
    counts = {}
    for v in values:
        counts[v] = counts.get(v, 0) + 1
    max_count = max(counts.values())
    mode_list = [k for k, c in counts.items() if c == max_count]
    return sorted(mode_list)

if __name__ == "__main__":
    prime_test_inputs = [-7, 0, 1, 2, 3, 4, 97, 221]
    print("Testing is_prime:")
    for val in prime_test_inputs:
        res = is_prime(val)
        print(f"is_prime({val}) = {res}")

    print("\nTesting median:")
    med1 = median([3, 1, 2])
    print(f"median([3, 1, 2]) = {med1}")
    med2 = median([4, 1, 3, 2])
    print(f"median([4, 1, 3, 2]) = {med2}")

    print("\nTesting modes:")
    mod = modes([4, 4, 9, 9, 15])
    print(f"modes([4, 4, 9, 9, 15]) = {mod}")
