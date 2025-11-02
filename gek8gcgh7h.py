import time
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

# Set up Chrome options
chrome_options = Options()
chrome_options.add_argument('--headless')  # Run in background
chrome_options.add_argument('--no-sandbox')
chrome_options.add_argument('--disable-dev-shm-usage')

# Initialize the driver
driver = webdriver.Chrome(options=chrome_options)

try:
    # Open Google
    driver.get('https://www.google.com')
    
    # Wait a bit to ensure the page loads
    time.sleep(2)
    
    # Print the page title as verification
    print('Page title:', driver.title)
    
    # You can perform additional actions here if needed
    
finally:
    # Close the browser
    driver.quit()
