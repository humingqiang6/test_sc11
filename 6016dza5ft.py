import requests
import json
import random
import string
import os

def call_rest_api():
    """
    Function to call a REST API and display the response
    """
    # Using JSONPlaceholder as a sample API
    url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make a GET request to the API
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            # Parse the JSON response
            data = response.json()
            
            print("API Response:")
            print(json.dumps(data, indent=2))
            
            # Return the data
            return data
        else:
            print(f"Error: Received status code {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred: {e}")
        return None

def generate_random_filename():
    """
    Generate a random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def save_current_script_to_random_file():
    """
    Save the current script to a randomly named .py file
    """
    # Read the current script's source code
    current_script_path = os.path.abspath(__file__)
    with open(current_script_path, 'r') as f:
        script_content = f.read()
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Save the script to the randomly named file
    with open(random_filename, "w") as f:
        f.write(script_content)
    
    print(f"Script saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    print("Calling REST API...")
    result = call_rest_api()
    
    if result:
        print("\nGenerating a new random filename for this script...")
        random_filename = save_current_script_to_random_file()
        print(f"Successfully saved to: {random_filename}")