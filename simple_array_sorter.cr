# Create an array with some elements
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

puts "Original array: #{array}"

# Sort the array
sorted_array = array.sort

puts "Sorted array: #{sorted_array}"

# Generate a simple random filename
random_suffix = (1000 + rand(9000)).to_i
filename = "array_sorted_#{Time.utc.to_unix}_#{random_suffix}.txt"

# Save the sorted array to the file
File.write(filename, sorted_array.join(", "))

puts "Sorted array saved to file: #{filename}"