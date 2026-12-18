import os
import sys

def rename_files_to_lowercase(folder_path):
    if not os.path.exists(folder_path):
        print(f"Error: The folder '{folder_path}' does not exist.")
        return
    
    if not os.path.isdir(folder_path):
        print(f"Error: '{folder_path}' is not a directory.")
        return
    
    for filename in os.listdir(folder_path):
        old_path = os.path.join(folder_path, filename)
        
        if os.path.isfile(old_path):
            new_filename = filename.lower()
            new_path = os.path.join(folder_path, new_filename)
            
            if old_path != new_path:
                os.rename(old_path, new_path)
                print(f"Renamed: '{filename}' -> '{new_filename}'")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python lowercase_rename.py <folder_path>")
        sys.exit(1)
    
    folder = sys.argv[1]
    rename_files_to_lowercase(folder)
