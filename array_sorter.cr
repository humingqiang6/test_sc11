# Create an array with some elements
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

puts "Original array: #{array}"

# Sort the array
sorted_array = array.sort

puts "Sorted array: #{sorted_array}"

# Generate a simple random filename using Time
timestamp = Time.utc.to_s.gsub(/[^\d]/, "")
random_name = "array_#{timestamp}_#{Random.rand(10000)}.txt"
filename = random_name

# Save the sorted array to the file
File.write(filename, sorted_array.join(", "))

puts "Sorted array saved to file: #{filename}"