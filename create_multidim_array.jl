# Create a multidimensional array in Julia and save it to a file with a random name

using Random
using Serialization

# Create a 3D multidimensional array (4x3x2)
multidim_array = Array{Float64, 3}(undef, 4, 3, 2)

# Fill the array with random values
for i in 1:4
    for j in 1:3
        for k in 1:2
            multidim_array[i, j, k] = rand()
        end
    end
end

# Generate a random filename
random_name = "array_" * string(rand(UInt64)) * ".dat"

# Save the array to the file
serialize(random_name, multidim_array)

println("Multidimensional array created and saved to: ", random_name)
println("Array dimensions: ", size(multidim_array))
println("Array content:")
display(multidim_array)