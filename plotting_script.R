# R script for creating a horizontal bar chart
# Demonstrates different visualization options

# Create sample data
set.seed(123)  # For reproducible random data
categories <- paste("Category", LETTERS[1:7])
values <- sample(10:100, 7, replace = TRUE)

# Create a horizontal bar chart
barplot(values, 
        names.arg = categories,
        main = "Horizontal Bar Chart Example",
        xlab = "Value",
        ylab = "Categories",
        col = rainbow(length(categories)),  # Different colors for each bar
        horiz = TRUE,  # Makes it horizontal
        border = "darkblue")

# Print summary statistics
cat("Data Summary:\n")
result <- data.frame(Category = categories, Value = values)
print(result)
cat("Mean value:", mean(values), "\n")
cat("Max value:", max(values), "for", categories[which.max(values)], "\n")
cat("Min value:", min(values), "for", categories[which.min(values)], "\n")

print("Horizontal bar chart created successfully!")