import numpy as np

def matrix_multiplication_demo():
    """
    Demonstrates matrix multiplication using NumPy
    """
    print("NumPy Matrix Multiplication Demo")
    print("=" * 35)
    
    # Create two random matrices
    matrix_a = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_b = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication using @ operator (recommended)
    result = matrix_a @ matrix_b
    print("\nResult of A @ B:")
    print(result)
    
    # Alternative method using np.dot()
    result_dot = np.dot(matrix_a, matrix_b)
    print("\nResult using np.dot():")
    print(result_dot)
    
    # Verify both methods give the same result
    print(f"\nBoth methods give same result: {np.array_equal(result, result_dot)}")
    
    # Create random square matrices for another example
    print("\n" + "=" * 35)
    print("Random 3x3 matrices example:")
    
    rand_matrix1 = np.random.rand(3, 3)
    rand_matrix2 = np.random.rand(3, 3)
    
    print("Random Matrix 1:")
    print(rand_matrix1)
    print("\nRandom Matrix 2:")
    print(rand_matrix2)
    
    result_random = rand_matrix1 @ rand_matrix2
    print("\nResult of multiplication:")
    print(result_random)

if __name__ == "__main__":
    matrix_multiplication_demo()