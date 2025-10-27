import cv2
import numpy as np
import random
import string

# Create a sample image (a simple colored rectangle with text)
def create_sample_image():
    # Create a white background image
    img = np.ones((400, 600, 3), dtype=np.uint8) * 255
    
    # Draw a rectangle
    cv2.rectangle(img, (50, 50), (550, 350), (0, 255, 0), -1)  # Green rectangle
    
    # Add some text
    cv2.putText(img, 'Sample Image', (200, 200), cv2.FONT_HERSHEY_SIMPLEX, 
                1, (0, 0, 0), 2, cv2.LINE_AA)
    
    # Draw a circle
    cv2.circle(img, (300, 200), 50, (255, 0, 0), -1)  # Blue circle
    
    return img

def main():
    # Create a sample image
    image = create_sample_image()
    
    # Generate a random filename
    random_filename = 'image_output_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.jpg'
    
    # Save the image with the random filename
    cv2.imwrite(random_filename, image)
    print(f"Image saved as: {random_filename}")
    
    # Try to display the image if display is available
    try:
        import os
        if os.environ.get('DISPLAY'):
            cv2.imshow('Sample Image', image)
            print("Displaying image... Press any key to close the image window...")
            cv2.waitKey(0)
            cv2.destroyAllWindows()
        else:
            print("No display environment detected, skipping image display")
    except:
        print("Could not display image (likely running in headless environment)")

if __name__ == "__main__":
    main()