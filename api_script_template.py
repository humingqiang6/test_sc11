import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def call_rest_api():
    """Call a REST API and save response to a randomly named .py file"""
    try:
        # Using JSONPlaceholder as a sample API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make the API request
        response = requests.get(url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Prepare content to save - API response and basic info
        content = f'''# API Response Data
# Retrieved from: {url}
# Status Code: {response.status_code}

api_response = {repr(response.json())}

print("API Response:")
print(api_response)
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w') as file:
            file.write(content)
        
        print(f"API data saved to: {random_filename}")
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"Error saving file: {e}")
        return None

if __name__ == "__main__":
    filename = call_rest_api()
    if filename:
        print(f"Successfully created file: {filename}")
    else:
        print("Failed to create API script file")