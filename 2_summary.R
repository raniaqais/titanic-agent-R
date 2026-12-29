# Load the package used to group the data.
library(dplyr)

# Load the third-class passenger data.
third_class <- read.csv("third_class.csv")

# Calculate the mean survival value for each sex.
survival_summary <- third_class |>
  group_by(Sex) |>
  summarise(mean_survived = mean(Survived))

# Save the summary without row numbers.
write.csv(survival_summary, "survival.csv", row.names = FALSE)
