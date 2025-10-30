#!/usr/bin/env python3
"""
A Python script that connects to Redis and sets a key-value pair.
"""

import redis
import random
import string

def generate_random_value():
    """Generate a random string value."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=20))

def main():
    """Main function to connect to Redis and set a key-value pair."""
    try:
        # Connect to Redis (assumes Redis is running on localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key and value
        random_key = 'random_key_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
        random_value = generate_random_value()
        
        # Set the key-value pair in Redis
        result = r.set(random_key, random_value)
        
        if result:
            print(f"Successfully set key '{random_key}' with value '{random_value}'")
        else:
            print("Failed to set the key-value pair")
            
    except redis.ConnectionError:
        print("Error: Could not connect to Redis server. Please make sure Redis is running.")
    except Exception as e:
        print(f"An error occurred: {e}")

if __name__ == "__main__":
    main()