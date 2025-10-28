import random
import string

# Create a random filename for the .py file
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save a simple script to the randomly named file
with open(random_filename, 'w') as f:
    f.write('print("Hello from randomly named file!")\n')

print(f"Script saved to randomly named file: {random_filename}")