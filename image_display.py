import cv2
import random
import string

def load_and_display_image(image_path):
    """
    Load an image using OpenCV and display it.
    
    Args:
        image_path: Path to the image file
    """
    # Load the image
    img = cv2.imread(image_path)
    
    if img is None:
        print(f"Error: Could not load image from {image_path}")
        return
    
    # Display the image in a window
    cv2.imshow('Image', img)
    
    # Wait for a key press and close the window
    cv2.waitKey(0)
    cv2.destroyAllWindows()

def generate_random_filename(length=8):
    """
    Generate a random filename with given length.
    
    Args:
        length: Length of the random part of the filename
        
    Returns:
        Random filename string
    """
    letters = string.ascii_lowercase + string.digits
    random_part = ''.join(random.choice(letters) for _ in range(length))
    return f"image_{random_part}.py"

if __name__ == "__main__":
    # Example usage
    image_path = "input_image.jpg"  # Change this to your image path
    
    # Load and display the image
    load_and_display_image(image_path)
    
    # Generate and print a random filename
    random_filename = generate_random_filename()
    print(f"\nRandom filename generated: {random_filename}")