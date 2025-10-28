import cv2
import numpy as np
import os
import random
import string

def load_and_save_image(image_path):
    """
    Load an image and save it with a random filename
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Generate a random filename for the saved image
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_path = f"{random_name}.jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_path, img)
    
    if success:
        print(f"Image successfully saved as {output_path}")
        return output_path
    else:
        print("Error: Could not save the image")
        return None

if __name__ == "__main__":
    # For demonstration, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple colored image for testing
        sample_img = np.zeros((300, 300, 3), dtype=np.uint8)
        sample_img[:, :100] = [255, 0, 0]      # Blue region
        sample_img[:, 100:200] = [0, 255, 0]   # Green region
        sample_img[:, 200:] = [0, 0, 255]      # Red region
        cv2.imwrite(test_image_path, sample_img)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    load_and_save_image(test_image_path)