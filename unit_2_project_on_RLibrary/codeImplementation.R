# Credit Card Fraud Detection - Minimal Project

# Install & load libraries
if (!require(tidyverse)) install.packages("tidyverse")
library(tidyverse)

# Load dataset (put creditcard.csv in same folder)
df <- read.csv("creditcard.csv")

# -------------------------------
# 1. EDA - Class Distribution
# -------------------------------
ggplot(df, aes(x = factor(Class), fill = factor(Class))) +
  geom_bar() +
  labs(title = "Class Distribution: Legit (0) vs Fraud (1)",
       x = "Transaction Class", y = "Count") +
  theme_minimal()

# -------------------------------
# 2. EDA - Amount Density
# -------------------------------
ggplot(df, aes(x = Amount, group = Class, fill = factor(Class))) +
  geom_density(alpha = 0.5) +
  scale_x_log10() +
  labs(title = "Density of Transaction Amounts",
       x = "Amount (Log Scale)", y = "Density") +
  theme_light()

# -------------------------------
# 3. Train Test Split
# -------------------------------
set.seed(123)
sample_size <- floor(0.8 * nrow(df))
train_indices <- sample(seq_len(nrow(df)), size = sample_size)

train_data <- df[train_indices, ]
test_data <- df[-train_indices, ]

# -------------------------------
# 4. Logistic Regression Model
# -------------------------------
model <- glm(Class ~ ., data = train_data, family = "binomial")

# -------------------------------
# 5. Predictions
# -------------------------------
predictions <- predict(model, test_data, type = "response")
result <- ifelse(predictions > 0.5, 1, 0)

# -------------------------------
# 6. Confusion Matrix
# -------------------------------
print(table(Predicted = result, Actual = test_data$Class))