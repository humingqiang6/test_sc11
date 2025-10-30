#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10]

# Using each block to iterate through the array and print elements
puts "Using 'each' block to iterate through the array:"
array.each do |element|
  puts element
end

puts "\nUsing 'each' with a one-line block syntax:"
array.each { |element| puts element }

puts "\nUsing 'each_with_index' to get both index and element:"
array.each_with_index do |element, index|
  puts "Index: #{index}, Element: #{element}"
end