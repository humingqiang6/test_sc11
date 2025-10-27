# R script to load a CSV file and print summary statistics

# Load required library (if needed for additional functionality)
# library(readr)  # Alternative CSV loading library

# Function to load CSV and print summary statistics
load_and_summarize <- function(file_path) {
  # Load the CSV file
  data <- read.csv(file_path, header = TRUE)
  
  cat("Summary Statistics for:", file_path, "\n")
  cat("========================================\n")
  
  # Print basic structure of the data
  cat("Data Structure:\n")
  str(data)
  
  cat("\nDimensions:", dim(data)[1], "rows and", dim(data)[2], "columns\n")
  
  # Print summary statistics
  cat("\nSummary Statistics:\n")
  print(summary(data))
  
  # Print column names
  cat("\nColumn Names:\n")
  print(names(data))
  
  # If there are numeric columns, print additional statistics
  numeric_cols <- sapply(data, is.numeric)
  if(any(numeric_cols)) {
    cat("\nNumeric Column Statistics:\n")
    numeric_data <- data[, numeric_cols, drop = FALSE]
    print(sapply(numeric_data, function(x) c(
      Mean = mean(x, na.rm = TRUE),
      Median = median(x, na.rm = TRUE),
      SD = sd(x, na.rm = TRUE),
      Min = min(x, na.rm = TRUE),
      Max = max(x, na.rm = TRUE)
    )))
  }
  
  # Return the loaded data
  return(data)
}

# Example usage (uncomment and modify the path to use):
# my_data <- load_and_summarize("your_file.csv")