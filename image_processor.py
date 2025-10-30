import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".jpg"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(image_path):
    """Load an image, display it, and save it with a random name."""
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Original image shape: {image.shape}")
    
    print("Image loaded successfully (display skipped in headless environment)")
    
    # Generate a random filename for saving
    random_filename = generate_random_filename(".jpg")
    
    # Save the image with the random filename
    success = cv2.imwrite(random_filename, image)
    
    if success:
        print(f"Image saved successfully as: {random_filename}")
    else:
        print("Error: Could not save the image")

if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple test image with colors
        test_image = np.zeros((300, 300, 3), dtype=np.uint8)
        test_image[:] = [255, 100, 50]  # Blue background
        
        # Add some shapes
        cv2.rectangle(test_image, (50, 50), (250, 250), (0, 255, 0), -1)  # Green square
        cv2.circle(test_image, (150, 150), 50, (0, 0, 255), -1)  # Red circle
        
        cv2.imwrite(test_image_path, test_image)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    process_image(test_image_path)