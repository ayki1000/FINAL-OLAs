
##########################################
# OLA 3 - Exercise 3.1
# Christmas shopping prediction for 2025
##########################################

library(dkstat)


##########################################
# 1. Select Q4 household consumption
##########################################

# Use NKH1 consumption data from Task 1
# Only keep the fourth quarter each year

cons_Q4 <- cons[
  grepl("Q4$", cons$TID),
]


# Create a year variable

cons_Q4$year <- as.numeric(
  substr(cons_Q4$TID, 1, 4)
)


# Sort the years

cons_Q4 <- cons_Q4[
  order(cons_Q4$year),
]


# Check the data

head(cons_Q4)

tail(cons_Q4)


##########################################
# 2. Create the Y variable
##########################################

# Y = 1 if Q4 consumption is higher
# than Q4 the year before
#
# Y = 0 if consumption is not higher

cons_Q4$Higher_Q4 <- c(
  NA,
  ifelse(
    diff(cons_Q4$value) > 0,
    1,
    0
  )
)


# Check the results

head(cons_Q4)


##########################################
# 3. Download official consumer confidence
##########################################

# Use FORV1 from Statistics Denmark
# Same official indicator as classmates

CCI_raw <- dst_get_data(
  "FORV1",
  query = list(
    INDIKATOR = "Consumer confidence indicator",
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)


# Keep January 2000 to September 2025

CCI_raw <- CCI_raw[
  CCI_raw$TID >= "2000M01" &
    CCI_raw$TID <= "2025M09",
]


##########################################
# 4. Create year and month variables
##########################################

CCI_raw$year <- as.numeric(
  substr(CCI_raw$TID, 1, 4)
)

CCI_raw$month <- as.numeric(
  substr(CCI_raw$TID, 6, 7)
)


##########################################
# 5. Keep Q3 consumer confidence
##########################################

# Q3 = July, August and September

CCI_Q3 <- CCI_raw[
  CCI_raw$month %in% c(7, 8, 9),
]


# Calculate average confidence for Q3
# of every year

CCI_Q3_year <- aggregate(
  value ~ year,
  data = CCI_Q3,
  FUN = mean,
  na.rm = TRUE
)


# Rename the confidence column

names(CCI_Q3_year)[2] <- "CCI_Q3"


# Check quarterly averages

head(CCI_Q3_year)

tail(CCI_Q3_year)


##########################################
# 6. Merge the X and Y variables
##########################################

# Match Q4 consumption with Q3 confidence
# from the same year

data_ml <- merge(
  cons_Q4[, c("year", "Higher_Q4")],
  CCI_Q3_year,
  by = "year"
)


# Only use years before 2025 for training

data_ml <- data_ml[
  data_ml$year >= 2000 &
    data_ml$year <= 2024,
]


# Remove missing observations

data_ml <- data_ml[
  complete.cases(data_ml),
]


# Check the data

head(data_ml)

tail(data_ml)

nrow(data_ml)


##########################################
# 7. Check the Y variable
##########################################

# Count the years with and without
# increased Q4 consumption

table(data_ml$Higher_Q4)


##########################################
# 8. Run logistic regression
##########################################

# Y = whether Q4 consumption increased
# X = consumer confidence in Q3
#
# family = binomial is used because
# our Y variable is either 0 or 1.

model_ml <- glm(
  Higher_Q4 ~ CCI_Q3,
  data = data_ml,
  family = binomial
)


# Show the regression results

summary(model_ml)


##########################################
# 9. Get consumer confidence for 2025Q3
##########################################

CCI_2025 <- CCI_Q3_year$CCI_Q3[
  CCI_Q3_year$year == 2025
]


# Show the confidence value

CCI_2025


##########################################
# 10. Predict Christmas shopping in 2025
##########################################

# Create new data for the prediction

new_2025 <- data.frame(
  CCI_Q3 = CCI_2025
)


# Predict the probability that Q4 2025
# consumption will exceed Q4 2024

probability_2025 <- predict(
  model_ml,
  newdata = new_2025,
  type = "response"
)


# Show the probability

probability_2025


##########################################
# 11. Make the final prediction
##########################################

# If probability is at least 50%,
# predict an increase (1).
#
# Otherwise, predict no increase (0).

prediction_2025 <- ifelse(
  probability_2025 >= 0.5,
  1,
  0
)


# Show the prediction

prediction_2025


##########################################
# 12. Create the results table
##########################################

result_31 <- data.frame(
  
  Quarter = "2025Q4",
  
  Consumer_confidence_Q3 = round(
    CCI_2025,
    2
  ),
  
  Probability_of_increase = round(
    as.numeric(probability_2025) * 100,
    1
  ),
  
  Prediction = prediction_2025
  
)


# Show the final result

print(result_31)


##########################################
# 13. Outputs for the report
##########################################

# SCREENSHOT 1
# Number of observations and Y values

nrow(data_ml)

table(data_ml$Higher_Q4)


# SCREENSHOT 2
# Logistic regression

summary(model_ml)


# SCREENSHOT 3
# Prediction for Christmas 2025

print(result_31)


##########################################
# Exercise 3.1 finished
##########################################
##########################################


##########################################
# Exercise 3.2
# Validation of the logistic regression
##########################################


##########################################
# 1. Select the years to test
##########################################

# Test the model from 2010 to 2024.
# Each year is predicted using only
# the years before it.

test_years <- 2010:2024


# Create an empty table for the results

validation_results <- data.frame(
  Year = numeric(),
  Actual = numeric(),
  Probability = numeric(),
  Predicted = numeric()
)


##########################################
# 2. Test the model year by year
##########################################

for (yr in test_years) {
  
  # Use only previous years for training
  
  training <- data_ml[
    data_ml$year < yr,
  ]
  
  
  # Select the year we want to predict
  
  test <- data_ml[
    data_ml$year == yr,
  ]
  
  
  # Run logistic regression
  
  model_test <- glm(
    Higher_Q4 ~ CCI_Q3,
    data = training,
    family = binomial
  )
  
  
  # Predict the probability of an increase
  
  p <- predict(
    model_test,
    newdata = test,
    type = "response"
  )
  
  
  # Convert probability to 0 or 1
  
  prediction <- ifelse(
    p >= 0.5,
    1,
    0
  )
  
  
  # Save the result
  
  validation_results <- rbind(
    validation_results,
    data.frame(
      Year = yr,
      Actual = test$Higher_Q4,
      Probability = as.numeric(p),
      Predicted = as.numeric(prediction)
    )
  )
  
}


# Show the results for all 15 years

print(validation_results)

View(validation_results)


##########################################
# 3. Check which predictions were correct
##########################################

# TRUE = correct prediction
# FALSE = incorrect prediction

validation_results$Correct <-
  validation_results$Actual ==
  validation_results$Predicted


# Show the results

print(validation_results)


# Count correct predictions

sum(validation_results$Correct)


# Count incorrect predictions

sum(!validation_results$Correct)


##########################################
# 4. Calculate accuracy
##########################################

# Accuracy = percentage of predictions
# that were correct.

accuracy_test <- mean(
  validation_results$Correct
)


# Show accuracy as a percentage

round(accuracy_test * 100, 1)


##########################################
# 5. Create a confusion matrix
##########################################

# Compare actual outcomes with predictions.

cm <- table(
  Actual = factor(
    validation_results$Actual,
    levels = c(0, 1)
  ),
  
  Predicted = factor(
    validation_results$Predicted,
    levels = c(0, 1)
  )
)


# Show confusion matrix

print(cm)


##########################################
# 6. Compare with a simple baseline
##########################################

# The baseline always predicts that
# Q4 household consumption increases.
#
# Therefore, its accuracy is the
# percentage of years with Actual = 1.

baseline_accuracy <- mean(
  validation_results$Actual == 1
)


# Compare the two models

accuracy_comparison <- data.frame(
  
  Model = c(
    "Logistic regression",
    "Always predict increase"
  ),
  
  Accuracy_percent = round(
    c(accuracy_test, baseline_accuracy) * 100,
    1
  )
)


print(accuracy_comparison)


##########################################
# 7. Calculate sensitivity and specificity
##########################################

# Sensitivity:
# How often the model correctly predicts
# an increase in consumption.

sensitivity <- cm["1", "1"] /
  sum(cm["1", ])


# Specificity:
# How often the model correctly predicts
# no increase in consumption.

specificity <- cm["0", "0"] /
  sum(cm["0", ])


# Average of the two measures

balanced_accuracy <- mean(
  c(sensitivity, specificity)
)


# Show results in percentages

round(sensitivity * 100, 1)

round(specificity * 100, 1)

round(balanced_accuracy * 100, 1)


##########################################
# 8. Find the years with wrong predictions
##########################################

# Show only incorrect predictions

wrong_predictions <- validation_results[
  validation_results$Correct == FALSE,
]


print(wrong_predictions)


##########################################
# 9. Compare with training accuracy
##########################################

# These are predictions for the same
# observations used to train model_ml
# in Exercise 3.1.

training_probability <- predict(
  model_ml,
  newdata = data_ml,
  type = "response"
)


training_prediction <- ifelse(
  training_probability >= 0.5,
  1,
  0
)


training_accuracy <- mean(
  training_prediction == data_ml$Higher_Q4
)


# Show training and validation accuracy

accuracy_summary <- data.frame(
  
  Method = c(
    "Training accuracy",
    "Walk-forward validation"
  ),
  
  Accuracy_percent = round(
    c(training_accuracy, accuracy_test) * 100,
    1
  )
)


print(accuracy_summary)


##########################################
# 10. Outputs for the report
##########################################

# SCREENSHOT 1
# Number of correct predictions

sum(validation_results$Correct)

nrow(validation_results)

round(accuracy_test * 100, 1)


# SCREENSHOT 2
# Confusion matrix

print(cm)


# SCREENSHOT 3
# Comparison with baseline

print(accuracy_comparison)


# SCREENSHOT 4
# Sensitivity and specificity

round(sensitivity * 100, 1)
round(specificity * 100, 1)
round(balanced_accuracy * 100, 1)


# SCREENSHOT 5
# Incorrect prediction years

print(wrong_predictions)


# SCREENSHOT 6
# Training versus validation accuracy

print(accuracy_summary)


##########################################
# Exercise 3.2 finished
##########################################

