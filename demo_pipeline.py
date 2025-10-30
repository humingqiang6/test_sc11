import random
import datetime

def generate_random_filename(extension):
    """Generate a random filename with timestamp"""
    random_id = random.randint(100000, 999999)
    timestamp = datetime.datetime.now().strftime("%Y%m%d%H%M%S")
    return f"output_{timestamp}_{random_id}{extension}"

def process_data(data):
    """Process data using a pipeline approach (similar to F#)"""
    # Double each element
    doubled = [x * 2 for x in data]
    # Keep only values greater than 10
    filtered = [x for x in doubled if x > 10]
    # Sort the values
    sorted_vals = sorted(filtered)
    # Reverse the order
    reversed_vals = list(reversed(sorted_vals))
    # Take only first 5 elements
    result = reversed_vals[:5]
    return result

def save_to_random_file(data):
    """Save processed data to a randomly named file"""
    filename = generate_random_filename(".txt")
    content = "\n".join(map(str, data))
    
    with open(filename, 'w') as f:
        f.write(content)
    
    print(f"Data saved to file: {filename}")
    return filename

# Example usage
sample_data = [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 20, 25, 30]

# Process the data
processed_data = process_data(sample_data)

# Save to random file
filename = save_to_random_file(processed_data)

print(f"Original data: {sample_data}")
print(f"Processed data: {processed_data}")
print(f"File name: {filename}")