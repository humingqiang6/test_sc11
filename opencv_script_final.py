import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (if possible), and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Check if we're in a headless environment (no display available)
    display_available = os.environ.get('DISPLAY') is not None
    
    if display_available:
        # Try to display the image, but handle the case where GUI is not available
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key in the image window to close it.")
            
            # Wait for a key press and then close the window
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image in GUI window: {e}")
            print("Image data loaded but not displayed.")
    else:
        print("Running in headless environment - skipping image display")
    
    # Create a random filename for the .py file
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Save this script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write('''import cv2
import numpy as np
import random
import string
import os

def load_and_display_image(image_path):
    """
    Load an image using OpenCV, display it (if possible), and save the script to a randomly named .py file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {img.shape}")
    
    # Check if we're in a headless environment (no display available)
    display_available = os.environ.get('DISPLAY') is not None
    
    if display_available:
        # Try to display the image, but handle the case where GUI is not available
        try:
            cv2.imshow('Loaded Image', img)
            print("Displaying image. Press any key in the image window to close it.")
            
            # Wait for a key press and then close the window
            cv2.waitKey(0)
            cv2.destroyAllWindows()
            print("Image displayed successfully")
        except cv2.error as e:
            print(f"Could not display image in GUI window: {e}")
            print("Image data loaded but not displayed.")
    else:
        print("Running in headless environment - skipping image display")
    
    # Create a random filename for the .py file
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    print(f"Random filename would be: {random_filename}")

if __name__ == "__main__":
    # Example usage - replace with your image path
    image_path = "example.jpg"  # Change this to your image path
    load_and_display_image(image_path)
''')
    
    print(f"Script saved to randomly named file: {random_filename}")

if __name__ == "__main__":
    # Example usage - replace with your image path
    image_path = "example.jpg"  # Change this to your image path
    load_and_display_image(image_path)