#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup
"""
import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Send GET request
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
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"

def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: A random filename with .py extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"scraped_titles_{random_string}.py"

def main():
    """
    Main function to demonstrate the scraping functionality
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test site with HTML
        "https://example.com",       # Common example site
    ]
    
    titles = {}
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        titles[url] = title
        print(f"Title: {title}")
        print("-" * 40)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"Saving results to: {random_filename}")
    
    # Write the scraped titles to the randomly named file
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write("# Scraped Page Titles\n")
        f.write("titles = {\n")
        for url, title in titles.items():
            f.write(f"    '{url}': '{title}',\n")
        f.write("}\n")
        
        f.write("\nif __name__ == '__main__':\n")
        f.write("    print('Scraped Titles:')\n")
        f.write("    for url, title in titles.items():\n")
        f.write("        print(f'{url}: {title}')\n")
    
    print(f"Successfully saved titles to {random_filename}")

if __name__ == "__main__":
    main()