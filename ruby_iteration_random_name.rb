#!/usr/bin/env ruby

# Array of different data types
fruits = ['apple', 'banana', 'cherry', 'date', 'elderberry']
numbers = [42, 17, 8, 91, 3, 77]
mixed_array = [1, 'hello', 3.14, :symbol, [1, 2, 3], {key: 'value'}]

puts "Fruits array:"
fruits.each { |fruit| puts "- #{fruit}" }

puts "\nNumbers array (with index):"
numbers.each_with_index do |number, index|
  puts "#{index + 1}. #{number}"
end

puts "\nMixed array (using select to filter strings):"
mixed_array.select { |item| item.is_a?(String) }.each do |string|
  puts "String found: #{string}"
end

puts "\nAll elements with their types:"
mixed_array.each do |element|
  puts "#{element} (#{element.class})"
end

# Using map to transform elements
squared_numbers = numbers.map { |num| num * num }
puts "\nOriginal numbers: #{numbers}"
puts "Squared numbers: #{squared_numbers}"

# Using block with conditional logic
puts "\nEven numbers only:"
numbers.each { |num| puts num if num.even? }