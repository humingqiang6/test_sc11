#!/usr/bin/env python3
"""
Python equivalent of Erlang list comprehension to generate a sequence
and save to a file with a random name.
"""

import random
import string

def generate_and_save():
    # Generate a sequence using list comprehension (equivalent to [X * 2 || X <- lists:seq(1, 10)] in Erlang)
    sequence = [x * 2 for x in range(1, 11)]
    
    # Generate a random filename
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"sequence_output_{random_suffix}.txt"
    
    # Write the sequence to the file
    with open(filename, 'w') as f:
        f.write(f"{sequence}\n")
    
    print(f"Sequence {sequence} saved to file: {filename}")
    return filename

if __name__ == "__main__":
    generate_and_save()