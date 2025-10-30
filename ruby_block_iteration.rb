#!/usr/bin/env ruby

# Create an array of sample elements
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5, true, false]

puts "Original array: #{array}"

puts "\nUsing each block to iterate through array:"
array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing each block with a different approach:"
array.each { |element| puts "Item: #{element}" }

puts "\nUsing each_with_index block:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end

# Another example with a numeric array
numbers = [10, 20, 30, 40, 50]
puts "\nNumbers array: #{numbers}"
puts "Doubled values:"
numbers.each { |num| puts num * 2 }