import cv2
import numpy as np
import os
import random
import string


def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    # Try to load a sample image - you can change this path to any image you have
    # If no image exists, we'll create a simple colored image
    image_path = "sample.jpg"  # This is a placeholder - you can change this
    
    # Create a sample image if the file doesn't exist
    if not os.path.exists(image_path):
        print(f"Sample image {image_path} not found, creating a simple colored image instead")
        image = np.zeros((300, 300, 3), dtype=np.uint8)
        image[:] = [255, 100, 50]  # Blue, Green, Red - orange color
        # Add some simple shapes to make the image more interesting
        cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
        cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
    else:
        image = cv2.imread(image_path)
        if image is None:
            print(f"Could not load image from {image_path}, creating a simple colored image instead")
            image = np.zeros((300, 300, 3), dtype=np.uint8)
            image[:] = [255, 100, 50]  # Blue, Green, Red - orange color
            # Add some simple shapes to make the image more interesting
            cv2.rectangle(image, (50, 50), (250, 250), (0, 255, 0), 2)
            cv2.circle(image, (150, 150), 50, (0, 0, 255), -1)
    
    # Check if running in a headless environment by checking for display
    display_env = os.environ.get('DISPLAY')
    if display_env:
        # Display the image if a display is available
        cv2.imshow('Loaded Image', image)
        print("Displaying image. Press any key to close the window and continue...")
        cv2.waitKey(0)
        cv2.destroyAllWindows()
    else:
        print("Running in headless environment, skipping window display")
        # Save the image to a file for preview instead
        temp_image_path = "temp_display_image.jpg"
        cv2.imwrite(temp_image_path, image)
        print(f"Image saved to {temp_image_path} for preview")
    
    # Generate random filename and save the script with that name
    random_filename = generate_random_filename()
    
    # Read the current script content
    with open(__file__, 'r') as f:
        script_content = f.read()
    
    # Write the script content to the new file with random name
    with open(random_filename, 'w') as f:
        f.write(script_content)
    
    print(f"Script saved with random name: {random_filename}")

if __name__ == "__main__":
    main()