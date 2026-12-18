import subprocess
import sys

def test_script():
    result = subprocess.run([sys.executable, "solution.py"], capture_output=True, text=True, check=True)
    output = result.stdout.strip()
    # Note: 2026-03-08 is the day DST starts in US (spring forward at 2:00 AM).
    # 01:30 EST + 2 hours elapsed = 04:30 EDT due to the 1-hour spring forward shift.
    assert "2026-03-08 04:30:00" in output, f"Unexpected output: {output}"

if __name__ == "__main__":
    test_script()
    print("All tests passed successfully.")
