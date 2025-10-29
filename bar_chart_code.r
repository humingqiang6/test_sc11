# R script to create a bar chart
# Create sample data
data <- c(23, 45, 56, 78, 32, 67)
names <- c("A", "B", "C", "D", "E", "F")

# Create the bar chart
barplot(data, 
        names.arg = names,
        main = "Sample Bar Chart",
        xlab = "Categories",
        ylab = "Values",
        col = "steelblue",
        border = "black")

# Optional: Save the plot to a file
# png("bar_chart.png")
# barplot(data, 
#         names.arg = names,
#         main = "Sample Bar Chart",
#         xlab = "Categories",
#         ylab = "Values",
#         col = "steelblue",
#         border = "black")
# dev.off()