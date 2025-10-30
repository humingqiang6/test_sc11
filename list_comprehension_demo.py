#!/usr/bin/env python3
"""
Demonstrates list comprehension similar to Erlang's list comprehension
Generates a sequence using list comprehension and saves to a file with random name
"""

import random
import string

def generate_sequence():
    """Generate a sequence using list comprehension (similar to Erlang's LC)"""
    # Example: Generate squares of numbers from 1 to 10
    sequence = [x*x for x in range(1, 11)]
    return sequence

def generate_random_filename():
    """Generate a random filename"""
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"sequence_{random_suffix}.txt"
    return filename

def save_to_random_file():
    """Generate sequence and save to a file with random name"""
    sequence = generate_sequence()
    filename = generate_random_filename()
    
    with open(filename, 'w') as f:
        f.write(str(sequence))
    
    print(f"Sequence {sequence} saved to file: {filename}")
    return filename, sequence

if __name__ == "__main__":
    save_to_random_file()