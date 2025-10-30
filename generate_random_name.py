import os
import random
import string
from shutil import copy2

def generate_random_filename(original_file, extension=".tex"):
    """Generate a random filename with the same extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def copy_with_random_name(source_file):
    """Copy the source file with a random name."""
    random_filename = generate_random_filename(source_file)
    destination_path = os.path.join(os.path.dirname(source_file), random_filename)
    
    copy2(source_file, destination_path)
    print(f"LaTeX document saved with random filename: {random_filename}")
    return destination_path

if __name__ == "__main__":
    source_file = "/workspace/sample_document.tex"
    if os.path.exists(source_file):
        random_file_path = copy_with_random_name(source_file)
        print(f"Original file: {source_file}")
        print(f"New random file: {random_file_path}")
    else:
        print(f"Source file {source_file} does not exist.")