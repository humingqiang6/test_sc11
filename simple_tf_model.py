import tensorflow as tf
import numpy as np

# Simple linear regression with TensorFlow
print("Creating a simple linear regression model...")

# Generate simple data
X = np.array([[1.0], [2.0], [3.0], [4.0]], dtype=np.float32)
y = np.array([[2.0], [4.0], [6.0], [8.0]], dtype=np.float32)  # y = 2*x

# Create a simple model
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(1, activation='linear')
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

print("Model created successfully!")
print("Model summary:")
model.summary()

# Train the model briefly
print("\nTraining the model...")
model.fit(X, y, epochs=5, verbose=0)

print("\nModel training completed!")
print("Predictions for input [5.0, 6.0]:", model.predict(np.array([[5.0], [6.0]]), verbose=0))

print("\nLinear regression model successfully built and trained!")