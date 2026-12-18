import os
import sys

def main():
    if len(sys.argv) > 1:
        folder_path = sys.argv[1]
    else:
        folder_path = "."

    if not os.path.isdir(folder_path):
        print(f"Error: {folder_path} is not a valid directory.")
        sys.exit(1)

    for filename in os.listdir(folder_path):
        old_path = os.path.join(folder_path, filename)
        
        if os.path.isfile(old_path):
            new_filename = filename.lower()
            new_path = os.path.join(folder_path, new_filename)
            
            if old_path != new_path:
                if os.path.exists(new_path):
                    print(f"Skipped (target exists): {filename} -> {new_filename}")
                else:
                    os.rename(old_path, new_path)
                    print(f"Renamed: {filename} -> {new_filename}")

if __name__ == "__main__":
    main()
