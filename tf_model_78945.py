import tensorflow as tf
import numpy as np

# Simple linear regression model with TensorFlow
print("Building a simple linear regression model with TensorFlow...")

# Generate sample data: y = 2*x + 1 + noise
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Input(shape=(1,)),
    tf.keras.layers.Dense(units=1, activation='linear')
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

print("Model architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
model.fit(X, y, epochs=50, verbose=0)

# Test the model
test_X = np.array([[0.0], [1.0], [2.0]], dtype=np.float32)
predictions = model.predict(test_X, verbose=0)

print("\nSample predictions:")
for i in range(len(test_X)):
    print(f"Input: {test_X[i][0]:.1f}, Predicted: {predictions[i][0]:.2f}")

# Extract learned parameters
weights, bias = model.layers[1].get_weights()  # Dense layer is at index 1
print(f"\nLearned weight: {weights[0][0]:.3f}")
print(f"Learned bias: {bias[0]:.3f}")

print("\nSimple linear regression model successfully built!")