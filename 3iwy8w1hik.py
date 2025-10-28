#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and display the response.
"""

import requests
import json

def call_rest_api():
    # Example API - JSONPlaceholder (a fake online REST API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(api_url)
        
        # Check if the request was successful
        if response.status_code == 200:
            print(f"Success! Status code: {response.status_code}")
            
            # Parse the JSON response
            data = response.json()
            
            # Display the response data
            print("Response data:")
            print(json.dumps(data, indent=2))
            
            return data
        else:
            print(f"Error! Status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

if __name__ == "__main__":
    call_rest_api()