import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt

# Generate synthetic data for linear regression
np.random.seed(42)
X = np.random.randn(100, 1).astype(np.float32)
y = 2 * X + 1 + 0.1 * np.random.randn(100, 1).astype(np.float32)

# Create a simple linear regression model using TensorFlow/Keras
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='sgd',  # Stochastic Gradient Descent
    loss='mean_squared_error',
    metrics=['mae']  # Mean Absolute Error
)

# Display model architecture
print("Model Architecture:")
model.summary()

# Train the model
print("\nTraining the model...")
history = model.fit(X, y, epochs=100, verbose=0)

# Get the trained weights and bias
weights, bias = model.layers[0].get_weights()
print(f"\nTrained weight: {weights[0][0]:.4f}")
print(f"Trained bias: {bias[0]:.4f}")
print(f"Actual weight: 2.0000, Actual bias: 1.0000")

# Make predictions
predictions = model.predict(X)

# Plot the results
plt.figure(figsize=(10, 6))
plt.scatter(X, y, alpha=0.5, label='Actual data')
plt.scatter(X, predictions, alpha=0.5, label='Predictions', color='red')
plt.xlabel('X')
plt.ylabel('y')
plt.title('Linear Regression with TensorFlow')
plt.legend()
plt.grid(True)
plt.show()

# Print final loss
final_loss = history.history['loss'][-1]
print(f"\nFinal loss: {final_loss:.4f}")

# Test the model with new data
test_X = np.array([[0.5], [-0.5], [1.5]], dtype=np.float32)
test_predictions = model.predict(test_X)
print(f"\nTest predictions for {test_X.flatten()}: {test_predictions.flatten()}")