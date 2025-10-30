# Create a list in Elixir and perform filtering and mapping operations
# This file demonstrates Elixir list operations

# Create a sample list
list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

# Filter the list to get only even numbers
filtered_list = Enum.filter(list, fn x -> rem(x, 2) == 0 end)

# Map the filtered list to square each number
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Print the results
IO.puts("Original list: #{inspect(list)}")
IO.puts("Filtered list (even numbers only): #{inspect(filtered_list)}")
IO.puts("Mapped list (squares of even numbers): #{inspect(mapped_list)}")

# Additional operations: filter for numbers greater than 5, then double them
filtered_greater_than_5 = list |> Enum.filter(&(&1 > 5))
doubled_list = filtered_greater_than_5 |> Enum.map(&(&1 * 2))

IO.puts("Numbers greater than 5: #{inspect(filtered_greater_than_5)}")
IO.puts("Doubled values: #{inspect(doubled_list)}")