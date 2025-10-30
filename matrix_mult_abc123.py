import numpy as np

def perform_matrix_multiplication():
    """
    This function demonstrates matrix multiplication using NumPy.
    """
    # Create two random matrices
    matrix_a = np.random.rand(3, 4)  # 3x4 matrix
    matrix_b = np.random.rand(4, 2)  # 4x2 matrix
    
    print("Matrix A (3x4):")
    print(matrix_a)
    print("\nMatrix B (4x2):")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    
    print("\nResult of A * B (3x2):")
    print(result)
    
    # Also demonstrate with predefined matrices
    print("\n" + "="*50)
    print("Using predefined matrices:")
    
    matrix_c = np.array([[1, 2, 3],
                         [4, 5, 6]])
    
    matrix_d = np.array([[7, 8],
                         [9, 10],
                         [11, 12]])
    
    print("Matrix C (2x3):")
    print(matrix_c)
    print("\nMatrix D (3x2):")
    print(matrix_d)
    
    result2 = np.dot(matrix_c, matrix_d)
    print("\nResult of C * D (2x2):")
    print(result2)
    
    return result, result2

if __name__ == "__main__":
    perform_matrix_multiplication()