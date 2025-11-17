#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API.
This script fetches data from a public API and displays the results.
"""

import requests
import json
import random
import string

def call_rest_api():
    """
    Function to call a REST API and return the response
    """
    # Using JSONPlaceholder API as an example public API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(url)
        
        # Check if the request was successful
        response.raise_for_status()
        
        # Parse the JSON response
        data = response.json()
        
        print("API Response:")
        print(json.dumps(data, indent=2))
        
        return data
        
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API request: {e}")
        return None

def save_to_random_file(content):
    """
    Function to save content to a randomly named .py file
    """
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Content saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Calling REST API...")
    api_data = call_rest_api()
    
    if api_data:
        # Create a new script with the API data
        script_content = f'''#!/usr/bin/env python3
\"\"\"
Generated Python script with API data
\"\"\"

import json

# API response data
api_response = {json.dumps(api_data, indent=4)}

def display_api_data():
    print("API Response Data:")
    print(json.dumps(api_response, indent=2))

if __name__ == "__main__":
    display_api_data()
'''
        # Save the script to a randomly named file
        random_file = save_to_random_file(script_content)
        print(f"Successfully created {random_file}")
    else:
        print("Failed to get API data")