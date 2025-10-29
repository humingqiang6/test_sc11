import numpy as np

def perform_matrix_multiplication():
    """
    Performs matrix multiplication using NumPy
    """
    print("Matrix Multiplication using NumPy")
    print("="*35)
    
    # Create two random matrices
    matrix_a = np.random.randint(1, 10, size=(3, 3))
    matrix_b = np.random.randint(1, 10, size=(3, 3))
    
    print("Matrix A:")
    print(matrix_a)
    print("\nMatrix B:")
    print(matrix_b)
    
    # Perform matrix multiplication
    result = np.dot(matrix_a, matrix_b)
    # Alternative: result = matrix_a @ matrix_b
    
    print("\nResult of A × B:")
    print(result)
    
    # Additional example with different dimensions
    print("\n" + "="*35)
    print("Example with different dimensions:")
    
    matrix_c = np.random.randint(1, 10, size=(2, 4))
    matrix_d = np.random.randint(1, 10, size=(4, 3))
    
    print("Matrix C (2x4):")
    print(matrix_c)
    print("\nMatrix D (4x3):")
    print(matrix_d)
    
    result_cd = np.dot(matrix_c, matrix_d)
    print("\nResult of C × D (2x3):")
    print(result_cd)
    
    return result, result_cd

if __name__ == "__main__":
    perform_matrix_multiplication()