import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np
import random
import string

# Generate a random filename
def generate_random_filename():
    random_string = ''.join(random.choice(string.ascii_lowercase) for i in range(10))
    return f"keras_model_{random_string}.py"

# Create a simple model with one dense layer (without specifying input_shape to avoid immediate initialization)
model = keras.Sequential([
    layers.Dense(10, activation='relu')  # Example: 10 neurons, ReLU activation
])

# Don't display model summary to avoid initialization delays

# Save model to a randomly named .py file
random_filename = generate_random_filename()

# Save the model architecture to the randomly named file
with open(random_filename, 'w') as f:
    f.write("# Keras model with one dense layer\n")
    f.write("import tensorflow as tf\n")
    f.write("from tensorflow import keras\n")
    f.write("from tensorflow.keras import layers\n\n")
    f.write("# Model definition\n")
    f.write("model = keras.Sequential([\n")
    f.write("    layers.Dense(10, activation='relu', input_shape=(784,))\n")
    f.write("])\n\n")
    f.write("# Model summary\n")
    f.write("model.summary()\n")

print(f"Model saved to {random_filename}")