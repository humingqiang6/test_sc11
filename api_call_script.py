import requests
import json

def call_api_and_save():
    """
    Function to call a REST API and display the response
    """
    try:
        # Using JSONPlaceholder as a sample API
        url = "https://jsonplaceholder.typicode.com/posts/1"
        
        # Make the GET request
        response = requests.get(url)
        
        # Check if the request was successful
        if response.status_code == 200:
            data = response.json()
            print("API call successful!")
            print("Response data:")
            print(json.dumps(data, indent=2))
            return data
        else:
            print(f"API call failed with status code: {response.status_code}")
            return None
            
    except requests.exceptions.RequestException as e:
        print(f"An error occurred while making the API call: {e}")
        return None

if __name__ == "__main__":
    call_api_and_save()