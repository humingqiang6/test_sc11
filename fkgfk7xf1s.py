import cv2
import numpy as np
import os
import random
import string

def main():
    # Load an image (using a placeholder - you can replace with your own image path)
    # For demonstration, let's create a simple synthetic image if no image exists
    image_path = "sample_image.jpg"
    
    # Check if the sample image exists, if not create one
    if not os.path.exists(image_path):
        print("Sample image not found, creating a synthetic image...")
        # Create a synthetic image with a colored rectangle
        img = np.zeros((400, 600, 3), dtype=np.uint8)
        img[:] = [255, 255, 255]  # White background
        
        # Draw a colored rectangle
        cv2.rectangle(img, (100, 100), (300, 300), (0, 255, 0), -1)  # Green rectangle
        cv2.putText(img, "Sample Image", (150, 200), cv2.FONT_HERSHEY_SIMPLEX, 1, (0, 0, 0), 2)
        
        # Save the synthetic image
        cv2.imwrite(image_path, img)
    
    # Load the image
    image = cv2.imread(image_path)
    
    if image is None:
        print("Error: Could not load image.")
        return
    
    # Check if running in a headless environment
    if os.getenv('DISPLAY') is None:
        # Likely in a headless environment, skip display
        print("Running in headless environment, skipping image display...")
    else:
        # Try to display the image
        try:
            cv2.imshow('Loaded Image', image)
            print("Displaying image. Press any key in the image window to continue...")
            cv2.waitKey(0)  # Wait for a key press
            cv2.destroyAllWindows()  # Close the image window
        except cv2.error as e:
            print("Could not display image: " + str(e))
            print("Continuing to save the image...")
    
    # Generate a random filename for the output
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    output_filename = "output_" + random_name + ".jpg"
    
    # Save the image with the random filename
    success = cv2.imwrite(output_filename, image)
    
    if success:
        print("Image saved successfully as " + output_filename)
    else:
        print("Error: Could not save image.")

if __name__ == "__main__":
    main()
