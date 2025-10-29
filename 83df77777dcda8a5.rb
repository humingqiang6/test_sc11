
# Create an array of elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Using each block to iterate through array:'
array.each do |element|
  puts element
end

puts '
Using each_with_index block:'
array.each_with_index do |element, index|
  puts "#{index}: #{element}"
end

puts '
Using map block to transform elements:'
capitalized = array.map do |element|
  element.capitalize
end
puts capitalized.join(', ')

puts '
Using select block to filter elements:'
long_names = array.select do |element|
  element.length > 5
end
puts "Elements with length > 5: #{long_names.join(', ')}"
