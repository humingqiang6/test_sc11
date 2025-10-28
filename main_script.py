import cv2
import numpy as np
import random
import string
import os

def generate_random_filename():
    """Generate a random filename with .jpg extension"""
    letters = string.ascii_lowercase
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}.jpg"

def main():
    # Load an image
    image_path = 'test_image.jpg'
    
    if not os.path.exists(image_path):
        print(f"Error: {image_path} not found!")
        return
    
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Image loaded successfully with shape: {image.shape}")
    
    # Check if we're in a headless environment before trying to display
    if os.getenv('DISPLAY') is None:
        print("Running in headless environment, skipping image display")
    else:
        try:
            # Display the image
            cv2.imshow('Original Image', image)
            
            # Wait for a key press and close the window
            print("Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        except cv2.error:
            print("Could not display image (possibly running in headless environment)")
    
    # Generate a random filename and save the image
    random_filename = generate_random_filename()
    
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print(f"Failed to save image as: {random_filename}")

if __name__ == "__main__":
    main()