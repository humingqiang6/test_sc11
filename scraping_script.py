#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title of a webpage given its URL.
    
    Args:
        url (str): The URL of the webpage to scrape
        
    Returns:
        str: The title of the webpage or an error message
    """
    try:
        # Add http:// if not present
        if not url.startswith(('http://', 'https://')):
            url = 'https://' + url
        
        # Make a request to the webpage
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the webpage: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def main():
    """
    Main function to demonstrate the scraping functionality.
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URL - you can modify this to scrape different websites
    url = input("Enter the URL to scrape (or press Enter for example.com): ").strip()
    
    if not url:
        url = "example.com"
    
    title = scrape_page_title(url)
    print(f"\nTitle of {url}:")
    print(title)
    
    # Generate a random filename
    random_filename = generate_random_filename(".txt")
    print(f"\nSaving result to: {random_filename}")
    
    # Save the result to a randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(f"URL: {url}\n")
        f.write(f"Title: {title}\n")
    
    print(f"Result saved successfully to {random_filename}")

if __name__ == "__main__":
    main()