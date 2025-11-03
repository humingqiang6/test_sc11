# Elixir list operations results
# Generated on 2025-11-03 16:01:43.267242Z

original_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
filtered_list = [2, 4, 6, 8, 10, 12, 14]
mapped_list = [4, 16, 36, 64, 100, 144, 196]

IO.puts("Original list: #{inspect(original_list)}")
IO.puts("Filtered list (even numbers only): #{inspect(filtered_list)}")
IO.puts("Mapped list (squares of even numbers): #{inspect(mapped_list)}")
