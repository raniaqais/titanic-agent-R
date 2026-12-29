# Load the package used to create the bar chart.
library(ggplot2)

# Load the survival summary data.
survival <- read.csv("survival.csv")

# Create a bar chart of mean survival by sex.
survival_plot <- ggplot(survival, aes(x = Sex, y = mean_survived)) +
  geom_col() +
  labs(x = "Sex", y = "Mean survival", title = "Mean survival by sex")

# Save the bar chart as an image.
ggsave("survival.png", plot = survival_plot)
