import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(5,)),  # Define input shape using Input layer
    layers.Dense(10, activation='relu')  # 10 neurons in the dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Example of how to use the model
# Generate dummy data for demonstration
x_train = np.random.random((100, 5))  # 100 samples, 5 features each
y_train = np.random.randint(0, 10, size=(100,))  # 100 labels from 0 to 9

# Train the model (just a few epochs for demonstration)
# model.fit(x_train, y_train, epochs=5, batch_size=10)

print("Keras model with one dense layer created successfully!")