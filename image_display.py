import cv2
import random
import string

# Generate a random filename for the .py file
def generate_random_filename(length=8):
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

# Load an image (you can replace 'image.jpg' with your actual image path)
image_path = 'image.jpg'  # Replace with your image path
image = cv2.imread(image_path)

if image is None:
    print(f"Error: Could not load image {image_path}. Please check the file path.")
else:
    # Display the image in a window
    cv2.imshow('Loaded Image', image)
    
    # Wait for a key press and close the window
    cv2.waitKey(0)
    cv2.destroyAllWindows()
    
    # Save the script itself to a randomly named .py file
    random_filename = generate_random_filename() + '.py'
    with open(random_filename, 'w') as f:
        f.write(f"""
import cv2

# This script was saved from the original image display script
# Random filename: {random_filename}

image_path = '{image_path}'
image = cv2.imread(image_path)

if image is not None:
    cv2.imshow('Image', image)
    cv2.waitKey(0)
    cv2.destroyAllWindows()
else:
    print("Error loading image")
""")
    
    print(f"Script saved to: {random_filename}")
