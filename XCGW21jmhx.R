# Load a CSV file and print summary statistics
# This script loads a CSV file and prints summary statistics

# Load the CSV file
# Note: You'll need to specify the correct file path for your CSV
csv_file <- "your_data.csv"  # Replace with your actual file path
data <- read.csv(csv_file)

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
str(data)

# Print dimensions of the data
print(paste("Data Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print first few rows
print("First 6 rows:")
print(head(data))