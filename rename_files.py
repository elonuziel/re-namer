import os
from pathlib import Path

def reverse_filenames(folder_path):
    # Ensure the folder exists
    if not os.path.exists(folder_path):
        print(f"The directory {folder_path} does not exist.")
        return

    # Iterate over all files in the directory
    for filename in os.listdir(folder_path):
        file_path = os.path.join(folder_path, filename)
        
        # Skip directories
        if os.path.isdir(file_path):
            continue

        # Split filename and extension
        name, ext = os.path.splitext(filename)
        
        # Reverse the name
        reversed_name = name[::-1]
        
        # Create new filename
        new_filename = reversed_name + ext
        new_file_path = os.path.join(folder_path, new_filename)
        
        # Rename the file
        try:
            os.rename(file_path, new_file_path)
            print(f"Renamed: '{filename}' -> '{new_filename}'")
        except OSError as e:
            print(f"Error renaming '{filename}': {e}")

if __name__ == "__main__":
    target_folder = "files_to_rename"
    reverse_filenames(target_folder)
