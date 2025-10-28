# R script to create a scatter plot and save it with a random filename

# Generate random data for the scatter plot
set.seed(123)  # For reproducible random results
x <- rnorm(100)  # 100 random x values from normal distribution
y <- 2 * x + rnorm(100, sd = 0.5)  # y values correlated with x

# Create a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Create the scatter plot
png(random_name, width = 800, height = 600)  # Create PNG device with specified dimensions
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19,  # Solid circles
     col = rgb(0.2, 0.4, 0.8, alpha = 0.6),  # Semi-transparent blue points
     cex = 1.2  # Point size
)
# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the PNG device to save the file
dev.off()

cat("Scatter plot saved as:", random_name, "\n")