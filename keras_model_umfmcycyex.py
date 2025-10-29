# Keras model with one dense layer
import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Model definition
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(784,))
])

# Model summary
model.summary()
