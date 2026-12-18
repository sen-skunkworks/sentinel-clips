import subprocess
import sys

def main():
    subprocess.run([sys.executable, "solution.py"], check=True)
    subprocess.run([sys.executable, "test_solution.py"], check=True)

if __name__ == "__main__":
    main()
