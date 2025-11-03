import tensorflow as tf
import numpy as np

print("Creating a basic linear regression model using TensorFlow...")

# Create simple dataset
X_data = np.array([[1.0], [2.0], [3.0], [4.0]], dtype=np.float32)
y_data = np.array([[2.1], [3.9], [6.2], [7.8]], dtype=np.float32)  # approximately y = 2*x

# Define variables for weight and bias
W = tf.Variable(tf.random.normal([1, 1]), name='weight')
b = tf.Variable(tf.zeros([1]), name='bias')

# Define the linear regression model: y = W*x + b
def linear_regression(x):
    return tf.matmul(x, W) + b

# Define the loss function (mean squared error)
def mean_square_error(y_pred, y_true):
    return tf.reduce_mean(tf.square(y_pred - y_true))

# Define optimizer
optimizer = tf.optimizers.SGD(learning_rate=0.01)

# Training function
def run_optimization():
    with tf.GradientTape() as g:
        pred = linear_regression(X_data)
        loss = mean_square_error(pred, y_data)
    
    # Compute gradients
    gradients = g.gradient(loss, [W, b])
    
    # Update W and b following gradients
    optimizer.apply_gradients(zip(gradients, [W, b]))
    return loss

print("Starting training...")

# Run training for a few steps
for step in range(10):
    loss = run_optimization()
    if step % 2 == 0:
        print(f"Step {step}, Loss: {loss:.4f}")

print("\nTraining completed!")
print(f"Learned weight: {W.numpy()[0][0]:.4f}")
print(f"Learned bias: {b.numpy()[0]:.4f}")

# Make a prediction
test_input = np.array([[5.0]], dtype=np.float32)
prediction = linear_regression(test_input)
print(f"Prediction for input 5.0: {prediction.numpy()[0][0]:.4f}")

print("\nBasic linear regression model successfully built and trained!")