# Create a matrix and perform transpose operation
println("Creating a 3x3 matrix...")

# Create a 3x3 matrix
matrix = [1 2 3; 4 5 6; 7 8 9]
println("Original matrix:")
display(matrix)
println()

# Perform transpose operation
transposed_matrix = transpose(matrix)
println("Transposed matrix:")
display(transposed_matrix)
println()

# Alternative syntax for transpose
transposed_matrix_alt = matrix'
println("Transposed matrix using ' operator:")
display(transposed_matrix_alt)
println()

# Create another example with a non-square matrix
println("\nCreating a 2x4 matrix...")
matrix2 = [1 2 3 4; 5 6 7 8]
println("Original 2x4 matrix:")
display(matrix2)
println()

transposed_matrix2 = matrix2'
println("Transposed to 4x2 matrix:")
display(transposed_matrix2)