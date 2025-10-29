from selenium import webdriver
from selenium.webdriver.chrome.options import Options
import time

def test_open_google():
    # Set up Chrome options (headless for server environment)
    chrome_options = Options()
    chrome_options.add_argument('--headless')  # Run in background
    chrome_options.add_argument('--no-sandbox')
    chrome_options.add_argument('--disable-dev-shm-usage')
    
    # Initialize the driver
    driver = webdriver.Chrome(options=chrome_options)
    
    try:
        # Open Google
        driver.get('https://www.google.com')
        
        # Wait a bit to see the page load
        time.sleep(2)
        
        # Print the title of the page
        print(f'Page title: {driver.title}')
        
        # Check if we're on the Google page
        assert 'Google' in driver.title
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == '__main__':
    test_open_google()
