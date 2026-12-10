
##########################################
# OLA 3 - Exercise 2.1
# Principal Component Regression (PCR)
##########################################
install.packages("pls")
library(pls)

# If the package is not installed, run:
# install.packages("pls")


##########################################
# 1. Combine the data
##########################################

# Consumption growth comes from NKH1.
# The 12 survey questions come from FORV1.
# Both datasets were created in Task 1.

pca_data <- merge(
  cons[, c("quarter", "real_growth")],
  survey_wide,
  by = "quarter"
)


# Keep the period from 2000Q1 to 2025Q3

pca_data <- pca_data[
  pca_data$quarter >= "2000Q1" &
    pca_data$quarter <= "2025Q3",
]


# Check the dataset

head(pca_data)

tail(pca_data)


##########################################
# 2. Remove missing observations
##########################################

# Q10 (F11) was missing in 2025Q3.
# PCA needs complete values for all questions.

pca_data <- pca_data[
  complete.cases(pca_data),
]


# Check number of quarters

nrow(pca_data)


# Check first and last quarter

head(pca_data$quarter, 1)

tail(pca_data$quarter, 1)


# Check that no values are missing

sum(is.na(pca_data))


##########################################
# 3. Run Principal Component Regression
##########################################

# Y = year-on-year real consumption growth
#
# X = all 12 consumer survey questions
#
# scale = TRUE puts the questions on
# comparable scales.
#
# validation = "CV" checks model performance
# using cross-validation.

set.seed(123)

pca_model <- pcr(
  real_growth ~ Q1 + Q2 + Q3 + Q4 +
    Q5 + Q6 + Q7 + Q8 +
    Q9 + Q10 + Q11 + Q12,
  data = pca_data,
  scale = TRUE,
  validation = "CV"
)


##########################################
# 4. Show the regression results
##########################################

summary(pca_model)


##########################################
# 5. Show the principal component loadings
##########################################

# These show how the original survey
# questions contribute to the components.
#
# We will use them in Exercise 2.2.

pca_loadings <- pca_model$loadings

print(pca_loadings)


##########################################
# 6. Plot the cross-validation error
##########################################

# MSEP = Mean Squared Error of Prediction.
# A lower value indicates smaller errors.

validationplot(
  pca_model,
  val.type = "MSEP"
)


##########################################
# 7. Find the number of components
# with the lowest cross-validation error
##########################################

cv_error <- as.numeric(
  MSEP(pca_model, estimate = "CV")$val
)


# Subtract 1 because the first error
# corresponds to zero components.

best_components <- which.min(cv_error) - 1


# Show the result

best_components


##########################################
# 8. Outputs for the report
##########################################

# Number of observations and period

nrow(pca_data)

head(pca_data$quarter, 1)

tail(pca_data$quarter, 1)


# Principal Component Regression

summary(pca_model)


# Number of components with lowest MSEP

best_components


##########################################
# Exercise 2.1 finished
##########################################
##########################################
##########################################

##########################################
# Exercise 2.2
# The three questions with highest weights
##########################################


##########################################
# 1. Get the PCA loadings
##########################################

# Use the PCA model from Exercise 2.1

pca_loadings <- pca_model$loadings


# Show the loadings

print(pca_loadings)


##########################################
# 2. Calculate weights
##########################################

# Use the first principal component
# Same method as our classmates

weights <- pca_loadings[, 1]^2


# Convert weights to percentages

weights_percent <- weights / sum(weights) * 100


# Show the weights

weights_percent


##########################################
# 3. Create a table of weights
##########################################

weight_table <- data.frame(
  Question = rownames(pca_loadings),
  Weight_percent = round(weights_percent, 2)
)


# Sort from highest to lowest

weight_table <- weight_table[
  order(weight_table$Weight_percent,
        decreasing = TRUE),
]


# Show all 12 questions

print(weight_table)


##########################################
# 4. Find the three highest weights
##########################################

top3_questions <- head(weight_table, 3)


# Show the result

print(top3_questions)


##########################################
# 5. Show the full question names
##########################################

# Use question_lookup from Exercise 1.1

top3_questions$Full_question <-
  question_lookup$INDIKATOR[
    match(
      top3_questions$Question,
      question_lookup$Question
    )
  ]


# Show the full question names

print(top3_questions)


##########################################
# 6. Total weight of the top three
##########################################

sum(top3_questions$Weight_percent)


##########################################
# 7. Outputs for the report
##########################################


# All questions ranked by weight

print(weight_table)



# Top three questions and full names

print(top3_questions)


# Combined weight of the three questions

sum(top3_questions$Weight_percent)


##########################################
# Exercise 2.2 finished
##########################################
##########################################
##########################################

##########################################
# Exercise 2.3
# PCA prediction for 2025Q3
##########################################


##########################################
# 1. Get survey values for 2025Q3
##########################################

# Use the quarterly data from Exercise 1.1

q3_pca <- survey_wide[
  survey_wide$quarter == "2025Q3",
  paste0("Q", 1:12)
]


# Show the 12 question values

print(q3_pca)


##########################################
# 2. Check missing values
##########################################

# We already know Q10 (F11) is missing

sum(is.na(q3_pca))

q3_pca$Q10


##########################################
# 3. Replace the missing Q10 value
##########################################

# Use the average Q10 value from the
# historical data used in Exercise 2.1.
#
# This is an assumption, not an actual
# survey observation for 2025Q3.

average_Q10 <- mean(
  pca_data$Q10,
  na.rm = TRUE
)


# Show the historical average

average_Q10


# Replace the missing value

q3_pca$Q10 <- average_Q10


# Check that no values are missing

sum(is.na(q3_pca))


##########################################
# 4. Predict real consumption growth
##########################################

# Use our existing PCA regression.
# Exercise 2.1 selected 2 components.

pca_forecast <- predict(
  pca_model,
  newdata = q3_pca,
  ncomp = best_components
)


# Show the prediction

pca_forecast


# Convert the prediction into one number

pca_prediction <- as.numeric(pca_forecast)


# Round to two decimals

round(pca_prediction, 2)


##########################################
# 5. Check how the missing value matters
##########################################

# As an alternative assumption, use
# the last available Q10 quarterly value.

q3_pca_last <- q3_pca

last_Q10 <- tail(
  pca_data$Q10,
  1
)

q3_pca_last$Q10 <- last_Q10


# Calculate another prediction

pca_forecast_last <- predict(
  pca_model,
  newdata = q3_pca_last,
  ncomp = best_components
)


# Show both results

sensitivity_table <- data.frame(
  Method = c(
    "Historical average for Q10",
    "Last available Q10"
  ),
  
  Predicted_growth = round(
    c(
      pca_prediction,
      as.numeric(pca_forecast_last)
    ),
    2
  )
)

print(sensitivity_table)


##########################################
# 6. Create the final result table
##########################################

pca_results_23 <- data.frame(
  Quarter = "2025Q3",
  
  Number_of_components = best_components,
  
  Predicted_real_growth = round(
    pca_prediction,
    2
  )
)


# Show final results

print(pca_results_23)


##########################################
# 7. Check model prediction error
##########################################

# From Exercise 2.1, using 2 components

summary(pca_model)


##########################################
# 8. Outputs for the report
##########################################

# Missing Q10 value and historical average

average_Q10

# Predicted real growth

print(pca_results_23)


# Effect of different assumptions

print(sensitivity_table)


##########################################
# Exercise 2.3 finished
##########################################
##########################################
##########################################

##########################################

##########################################
# Exercise 2.4
# DI forecast compared with actual growth
##########################################


##########################################
# 1. Get consumption data for 2015
##########################################

# Use the NKH1 data from Exercise 1.2

cons_2015 <- cons[
  cons$TID >= "2015Q1" &
    cons$TID <= "2015Q4",
]


# Show the four quarters

cons_2015


##########################################
# 2. Get consumption data for 2016
##########################################

cons_2016 <- cons[
  cons$TID >= "2016Q1" &
    cons$TID <= "2016Q4",
]


# Show the four quarters

cons_2016


##########################################
# 3. Check number of quarters
##########################################

nrow(cons_2015)

nrow(cons_2016)


##########################################
# 4. Calculate actual annual real growth
##########################################

# Calculate total consumption for each year

total_2015 <- sum(cons_2015$value)

total_2016 <- sum(cons_2016$value)


# Calculate growth from 2015 to 2016

actual_growth_2016 <- (
  total_2016 / total_2015 - 1
) * 100


# Show actual growth

round(actual_growth_2016, 2)


##########################################
# 5. Compare with DI's forecast
##########################################

# DI forecast from the 2016 article:
# A little over 2% real growth.
#
# Keep this approximate because the
# article does not give us a precise
# numerical value here.

comparison_24 <- data.frame(
  
  Measure = c(
    "DI forecast for 2016",
    "Actual real growth in 2016"
  ),
  
  Growth = c(
    "A little over 2%",
    paste0(round(actual_growth_2016, 2), "%")
  )
)


# Show comparison

print(comparison_24)


##########################################
# 6. Outputs for the report
##########################################

# SCREENSHOT 1
# Show number of quarters

nrow(cons_2015)
nrow(cons_2016)


# SCREENSHOT 2
# Actual growth in 2016

round(actual_growth_2016, 2)


# SCREENSHOT 3
# Comparison with DI

print(comparison_24)


##########################################
# Exercise 2.4 finished
##########################################



