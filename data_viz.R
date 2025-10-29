# R script to create a bar chart with different approach
# Using ggplot2 for more advanced visualization

# Load required library (install if not present)
if (!require(ggplot2)) {
  install.packages("ggplot2", quiet = TRUE)
  library(ggplot2)
}

# Create sample data
data <- data.frame(
  category = c("Product A", "Product B", "Product C", "Product D", "Product E"),
  sales = c(120, 200, 150, 300, 180)
)

# Create bar chart using ggplot2
p <- ggplot(data, aes(x = category, y = sales)) +
  geom_bar(stat = "identity", fill = "steelblue", color = "black") +
  labs(title = "Sales by Product",
       x = "Product",
       y = "Sales") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# Display the plot
print(p)

# Optional: Save the plot
# ggsave("bar_chart_ggplot.png", plot = p, width = 8, height = 6)

print("Advanced bar chart created successfully!")
print(data)