import cv2
import numpy as np
import os
import random
import string

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"{random_name}{extension}"

def process_image(image_path):
    """Load an image, display it, and save it to a randomly named .py file."""
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    print(f"Original image shape: {image.shape}")
    
    # Display the image (in a headless-friendly way)
    print("Image loaded successfully (display skipped in headless environment)")
    
    # Generate a random filename with .py extension
    random_filename = generate_random_filename(".py")
    
    # Save the image data as Python code that reconstructs the image
    with open(random_filename, 'w') as f:
        f.write("# This Python file contains image data\n")
        f.write("import numpy as np\n")
        f.write("import cv2\n\n")
        f.write(f"# Image shape: {image.shape}\n")
        f.write("image_data = np.array([\n")
        
        # Write the image data in a format that can be reconstructed
        for i, row in enumerate(image):
            f.write("    [")
            for j, pixel in enumerate(row):
                f.write(f"[{pixel[0]}, {pixel[1]}, {pixel[2]}]")
                if j < len(row) - 1:
                    f.write(", ")
            f.write("]")
            if i < len(image) - 1:
                f.write(",")
            f.write("\n")
        f.write("], dtype=np.uint8)\n\n")
        f.write("# Display the reconstructed image\n")
        f.write("cv2.imshow('Reconstructed Image', image_data)\n")
        f.write("print('Press any key to close...')\n")
        f.write("cv2.waitKey(0)\n")
        f.write("cv2.destroyAllWindows()\n")
    
    print(f"Image data saved successfully as: {random_filename}")

if __name__ == "__main__":
    # For this example, we'll create a simple test image if one doesn't exist
    test_image_path = "test_image.jpg"
    
    # Create a sample image if it doesn't exist
    if not os.path.exists(test_image_path):
        # Create a simple test image with colors
        test_image = np.zeros((100, 100, 3), dtype=np.uint8)
        test_image[:] = [255, 100, 50]  # Blue background
        
        # Add some shapes
        cv2.rectangle(test_image, (25, 25), (75, 75), (0, 255, 0), -1)  # Green square
        cv2.circle(test_image, (50, 50), 20, (0, 0, 255), -1)  # Red circle
        
        cv2.imwrite(test_image_path, test_image)
        print(f"Created test image: {test_image_path}")
    
    # Process the image
    process_image(test_image_path)