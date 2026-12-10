
##########################################
# OLA 3 - Exercise 1.1
# All combinations of 12 survey questions
##########################################

library(dkstat)


##########################################
# 1. Define the 12 question codes
##########################################

# F1 is the overall consumer confidence indicator.
# F2 to F13 are the 12 individual questions.
question_codes <- paste0("F", 2:13)


##########################################
# 2. Download data from Statistics Denmark
##########################################

survey_raw <- dst_get_data(
  "FORV1",
  query = list(
    INDIKATOR = "*",
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)


# Keep January 2000 to September 2025
survey_raw <- survey_raw[
  survey_raw$TID >= "2000M01" &
    survey_raw$TID <= "2025M09",
]


##########################################
# 3. Select the 12 individual questions
##########################################

# Extract F codes from the question names.
# Example: "F6 Development..." becomes "F6".
survey_raw$F_code <- sub(
  " .*",
  "",
  as.character(survey_raw$INDIKATOR)
)


# Keep only F2 to F13.
# This removes F1.
survey_raw <- survey_raw[
  survey_raw$F_code %in% question_codes,
]


# Assign Q1 to Q12.
# F2 becomes Q1, F3 becomes Q2, etc.
survey_raw$Question <- paste0(
  "Q",
  match(survey_raw$F_code, question_codes)
)


# Check that all 12 questions were found
length(unique(survey_raw$Question))

table(survey_raw$Question)


# Show which original question matches each Q number
question_lookup <- unique(
  survey_raw[, c("Question", "INDIKATOR")]
)

question_lookup <- question_lookup[
  order(as.numeric(sub("Q", "", question_lookup$Question))),
]

print(question_lookup)


##########################################
# 4. Convert months into quarters
##########################################

# Extract month number
survey_raw$month <- as.numeric(
  substr(survey_raw$TID, 6, 7)
)


# Convert months into quarters
survey_raw$quarter <- paste0(
  substr(survey_raw$TID, 1, 4),
  "Q",
  (survey_raw$month - 1) %/% 3 + 1
)


# Check the result
head(survey_raw)


##########################################
# 5. Calculate quarterly averages
##########################################

# Calculate the average of the monthly values.
# Same method as OLA 2.
survey_q <- aggregate(
  value ~ quarter + Question,
  data = survey_raw,
  FUN = mean,
  na.rm = TRUE
)


# Check quarterly averages
head(survey_q)


##########################################
# 6. Put questions into separate columns
##########################################

# Convert from long to wide format
survey_wide <- reshape(
  survey_q,
  idvar = "quarter",
  timevar = "Question",
  direction = "wide"
)


# Rename value.Q1 to Q1, etc.
names(survey_wide) <- sub(
  "value.",
  "",
  names(survey_wide),
  fixed = TRUE
)


# Arrange quarters and questions
survey_wide <- survey_wide[
  order(survey_wide$quarter),
  c("quarter", paste0("Q", 1:12))
]


# Check the quarterly dataset
head(survey_wide)

tail(survey_wide)

nrow(survey_wide)

View(survey_wide)


##########################################
# Check for missing values
##########################################

# Count missing values for each question
colSums(is.na(survey_wide))


##########################################
# 7. Adjust the direction of Q5 and Q7
##########################################

# Q5 = F6: Price developments
# Q7 = F8: Unemployment expectations
#
# Reverse their signs so the questions
# have a consistent economic direction.

survey_wide$Q5 <- -survey_wide$Q5

survey_wide$Q7 <- -survey_wide$Q7


##########################################
# 8. Create all possible combinations
##########################################

# Make a vector containing Q1 to Q12
question_numbers <- paste0("Q", 1:12)


# Create an empty list
all_combinations <- list()


# Create combinations of 1 to 12 questions
for (n in 1:12) {
  
  new_combinations <- combn(
    question_numbers,
    n,
    simplify = FALSE
  )
  
  all_combinations <- c(
    all_combinations,
    new_combinations
  )
}


# Check number of combinations
# Expected result: 4095
length(all_combinations)


##########################################
# 9. Create a table of all combinations
##########################################
combination_table <- data.frame(
  
  Indicator = paste0(
    "C",
    1:length(all_combinations)
  ),
  
  Number_of_questions = sapply(
    all_combinations,
    length
  ),
  
  Questions = sapply(
    all_combinations,
    paste,
    collapse = " + "
  )
)


# Show examples of the combinations
head(combination_table, 20)

tail(combination_table, 10)


# View the complete table
View(combination_table)


##########################################
# 10. Calculate each combined indicator
##########################################

# Calculate the average of the selected
# questions for every combination.
#
# Each question receives equal weight.
# Missing question values produce NA.
indicator_values <- data.frame(
  quarter = survey_wide$quarter
)


for (i in 1:length(all_combinations)) {
  
  selected_questions <- all_combinations[[i]]
  
  indicator_values[[paste0("C", i)]] <- rowMeans(
    survey_wide[, selected_questions, drop = FALSE],
    na.rm = FALSE
  )
}


# Show the first six indicators
head(indicator_values[, 1:7])


# Check number of rows and columns
nrow(indicator_values)

ncol(indicator_values) - 1


##########################################
# 11. Save results as CSV files
##########################################

# File 1: Overview of all combinations
write.csv(
  combination_table,
  "OLA3_1_1_combinations.csv",
  row.names = FALSE
)


# File 2: Quarterly values for all indicators
write.csv(
  indicator_values,
  "OLA3_1_1_indicators.csv",
  row.names = FALSE
)


# File 3: Original 12 quarterly questions
write.csv(
  survey_wide,
  "OLA3_1_1_questions_quarterly.csv",
  row.names = FALSE
)


##########################################
# 12. Final checks
##########################################

cat("Number of questions:",
    length(unique(survey_raw$Question)), "\n")

cat("Number of quarters:",
    nrow(survey_wide), "\n")

cat("Number of combinations:",
    length(all_combinations), "\n")

cat("First quarter:",
    head(survey_wide$quarter, 1), "\n")

cat("Last quarter:",
    tail(survey_wide$quarter, 1), "\n")


##########################################
# 13. Outputs for the report
##########################################

# Show examples of the combinations

rbind(
  head(combination_table, 3),
  tail(combination_table, 1)
)

length(all_combinations)


# Show the analysis period
head(survey_wide$quarter, 1)
tail(survey_wide$quarter, 1)

# Show number of quarters
nrow(survey_wide)

# Show missing values per question
colSums(is.na(survey_wide))

##########################################
# Exercise 1.1 finished
##########################################
##########################################
##########################################

##########################################
##########################################
## Exercise 1.2
# R-squared and consumer confidence
##########################################

library(dkstat)

# Run Exercise 1.1 first so that
# indicator_values and combination_table exist.


##########################################
# 1. Retrieve household consumption data
##########################################

# Same method as OLA 2
cons_meta <- dst_meta("NKH1", lang = "en")

cons_meta$variables
str(cons_meta$values)


cons_query <- list(
  "P.31 Household consumption expenditure",
  "2020-prices, chained values",
  "Seasonally adjusted",
  "*"
)

names(cons_query) <- cons_meta$variables$id


cons <- dst_get_data(
  "NKH1",
  query = cons_query,
  lang = "en",
  parse_dst_tid = FALSE
)


# Keep data from 1999Q1 to 2025Q3.
# We need 1999 to calculate growth for 2000.

cons <- cons[
  cons$TID >= "1999Q1" &
    cons$TID <= "2025Q3",
]

cons <- cons[order(cons$TID), ]


##########################################
# 2. Calculate annual real growth
##########################################

# Compare each quarter with the same
# quarter one year earlier.
cons$real_growth <- NA

cons$real_growth[5:nrow(cons)] <- (
  cons$value[5:nrow(cons)] /
    cons$value[1:(nrow(cons) - 4)] - 1
) * 100


cons$quarter <- cons$TID


# Check the results
head(cons)

tail(cons)


##########################################
# 3. Match consumption and indicators
##########################################

# Match the consumption growth with
# the quarters from Exercise 1.1.
y <- cons$real_growth[
  match(indicator_values$quarter, cons$quarter)
]


# Check number of observations
length(y)

nrow(indicator_values)


##########################################
# 4. Handle missing values
##########################################

# Q10 (F11) had one missing quarterly value.
#
# We use the same complete quarters for
# all indicators to make a fair comparison.
#
# C4095 includes all 12 questions.
# If C4095 is complete, the 12 questions
# are all available for that quarter.

valid <- complete.cases(
  y,
  indicator_values$C4095
)


# Show which quarters are excluded
indicator_values$quarter[!valid]


# Keep only the complete quarters
y <- y[valid]

indicator_data <- indicator_values[valid, ]


# Check observations and dates
length(y)

head(indicator_data$quarter, 1)

tail(indicator_data$quarter, 1)


##########################################
# 5. Calculate R-squared for all indicators
##########################################

# Create an empty vector for R-squared
R2 <- rep(NA, 4095)


# Run one regression for each indicator
for (i in 1:4095) {
  
  x <- indicator_data[[i + 1]]
  
  model <- lm(y ~ x)
  
  R2[i] <- summary(model)$r.squared
  
}


# Check number of R-squared values
length(R2)


##########################################
# 6. Find the best indicator
##########################################

# Find the highest R-squared
best_R2 <- max(R2, na.rm = TRUE)


# Find the position of the best indicator
best_number <- which.max(R2)


# Find its indicator name
best_indicator <- combination_table$Indicator[
  best_number
]


# Find the questions it contains
best_questions <- combination_table$Questions[
  best_number
]


# Show results
best_indicator

best_questions

best_R2


##########################################
# 7. Show the 10 best indicators
##########################################

R2_table <- data.frame(
  Indicator = combination_table$Indicator,
  Questions = combination_table$Questions,
  R_squared = R2
)


# Sort from highest to lowest R-squared
R2_table <- R2_table[
  order(R2_table$R_squared, decreasing = TRUE),
]


# Show the 10 best indicators
top10 <- head(R2_table, 10)

top10$R_squared <- round(
  top10$R_squared, 3
)

print(top10)


##########################################
# 8. Recreate DI's indicator from OLA 2
##########################################

# DI uses four questions:
#
# F2  = Q1: Household financial situation
# F4  = Q3: General economic situation
# F9  = Q8: Major purchases at present
# F10 = Q9: Major purchases next 12 months
#
# C1, C3, C8 and C9 are these
# individual questions in our dataset.
DI_indicator <- (
  indicator_data$C1 +
    indicator_data$C3 +
    indicator_data$C8 +
    indicator_data$C9
) / 4


# Run the DI regression
model_DI <- lm(
  y ~ DI_indicator
)


# Calculate DI's R-squared
DI_R2 <- summary(model_DI)$r.squared


DI_R2


##########################################
# 9. Compare best indicator with DI
##########################################

# Difference in R-squared
difference_R2 <- best_R2 - DI_R2


# Create comparison table
comparison_table <- data.frame(
  
  Indicator = c(
    "Our best indicator",
    "DI indicator"
  ),
  
  R_squared = round(
    c(best_R2, DI_R2),
    3
  ),
  
  Explained_variation_percent = round(
    c(best_R2, DI_R2) * 100,
    1
  ),
  
  Number_of_quarters = c(
    length(y),
    length(y)
  )
)


# Show the comparison
print(comparison_table)


# Show difference
difference_R2


##########################################
# 10. Check the best regression
##########################################

# Retrieve the best indicator values
best_values <- indicator_data[[best_indicator]]


# Run the regression for the best indicator
model_best <- lm(
  y ~ best_values
)


# Show the regression summary
summary(model_best)
##########################################
# 11. Optional simple comparison graph
##########################################

barplot(
  comparison_table$R_squared,
  names.arg = comparison_table$Indicator,
  col = c("steelblue", "grey70"),
  main = "Our best indicator compared with DI",
  ylab = "R-squared",
  ylim = c(0, 1)
)


##########################################
# 12. Outputs for the report
##########################################

# Best indicator and its questions
best_indicator
best_questions
best_R2


# Comparison with DI
print(comparison_table)


# Top 10 combinations
print(top10)



# Number of quarters and excluded dates
length(y)

indicator_values$quarter[!valid]


##########################################
# Exercise 1.2 finished
##########################################
##########################################
##########################################


##########################################
# Exercise 1.3
# Questions in the best indicator
##########################################

##########################################
# 1. Show the best indicator
#########################################
best_indicator

best_questions

best_R2


##########################################
# 2. Show the original question names
##########################################

# Question lookup was created in 1.1
print(question_lookup)


##########################################
# 3. Compare alternative indicators
##########################################

# Select three indicators from 1.2
alternatives <- R2_table[
  R2_table$Indicator %in%
    c("C3264", "C3089", "C1436"),
]


# Round R-squared to three decimals
alternatives$R_squared <- round(
  alternatives$R_squared,
  3
)


# Show the comparison
print(alternatives)


##########################################
# 4. Compare explained variation
##########################################
alternatives$R_squared * 100


##########################################
# Exercise 1.3 finished
##########################################
##########################################
##########################################


##########################################
# Exercise 1.4
# Forecast consumption growth in 2025Q3
# and 2025Q4
##########################################

library(dkstat)


##########################################
# 1. Create the regression models
##########################################

# Our best indicator C3264 cannot be used
# for 2025Q3 because F11 is missing.
#
# Instead, we use C3089, which is the
# second-best indicator from Exercise 1.2.
#
# We also compare with DI's indicator.


# Create a dataset with the same 102
# quarters used in Exercise 1.2.
training_data <- data.frame(
  real_growth = y,
  our_indicator = indicator_data$C3089,
  DI_indicator = (
    indicator_data$C1 +
      indicator_data$C3 +
      indicator_data$C8 +
      indicator_data$C9
  ) / 4
)


# Regression using our indicator
model_our <- lm(
  real_growth ~ our_indicator,
  data = training_data
)


# Regression using DI's indicator
model_DI_14 <- lm(
  real_growth ~ DI_indicator,
  data = training_data
)


# View regression results
summary(model_our)

summary(model_DI_14)


##########################################
# 2. Find indicator values for 2025Q3
##########################################

# C3089 already exists in Exercise 1.1.
q3_our <- indicator_values$C3089[
  indicator_values$quarter == "2025Q3"
]


# DI uses four survey questions:
# Q1, Q3, Q8 and Q9.
q3_data <- survey_wide[
  survey_wide$quarter == "2025Q3",
]


q3_DI <- (
  q3_data$Q1 +
    q3_data$Q3 +
    q3_data$Q8 +
    q3_data$Q9
) / 4


# Show the indicator values
q3_our

q3_DI


##########################################
# 3. Download October 2025 survey data
##########################################

# We need October because it is the
# first month of 2025Q4.
oct_raw <- dst_get_data(
  "FORV1",
  query = list(
    INDIKATOR = "*",
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)


# Keep only October 2025
oct_raw <- oct_raw[
  oct_raw$TID == "2025M10",
]


# Extract question codes
oct_raw$F_code <- sub(
  " .*",
  "",
  as.character(oct_raw$INDIKATOR)
)


# Keep F2 to F13
oct_raw <- oct_raw[
  oct_raw$F_code %in% question_codes,
]


# Check October data
print(oct_raw)


##########################################
# 4. Calculate indicator values for 2025Q4
##########################################

# Make a vector with Q1 to Q12
oct_values <- rep(NA_real_, 12)

names(oct_values) <- paste0("Q", 1:12)


# Put October values in the right places
oct_values[
  paste0(
    "Q",
    match(oct_raw$F_code, question_codes)
  )
] <- oct_raw$value


# Show all October values
print(oct_values)


# C3089 contains:
# Q2, Q3, Q6, Q8, Q9, Q11, Q12

q4_our <- mean(
  oct_values[
    c("Q2", "Q3", "Q6",
      "Q8", "Q9", "Q11", "Q12")
  ]
)


# DI contains:
# Q1, Q3, Q8, Q9
q4_DI <- mean(
  oct_values[
    c("Q1", "Q3", "Q8", "Q9")
  ]
)


# Show October-based indicator values
q4_our

q4_DI


##########################################
# 5. Predict consumption growth
##########################################

# Prepare the indicator values
# for 2025Q3 and 2025Q4.
forecast_data <- data.frame(
  quarter = c("2025Q3", "2025Q4"),
  
  our_indicator = c(
    q3_our,
    q4_our
  ),
  
  DI_indicator = c(
    q3_DI,
    q4_DI
  )
)


# Predict using our model
forecast_data$forecast_our <- predict(
  model_our,
  newdata = forecast_data
)


# Predict using DI's model
forecast_data$forecast_DI <- predict(
  model_DI_14,
  newdata = forecast_data
)


# Show the results
print(forecast_data)


##########################################
# 6. Create a comparison table
##########################################
forecast_results <- data.frame(
  
  Quarter = forecast_data$quarter,
  
  Our_indicator_C3089 = round(
    forecast_data$forecast_our,
    2
  ),
  
  DI_indicator = round(
    forecast_data$forecast_DI,
    2
  )
)


print(forecast_results)


##########################################
# 7. Compare model R-squared
##########################################

model_comparison <- data.frame(
  
  Indicator = c(
    "Our indicator C3089",
    "DI indicator"
  ),
  
  R_squared = round(
    c(
      summary(model_our)$r.squared,
      summary(model_DI_14)$r.squared
    ),
    3
  )
)


print(model_comparison)


##########################################
# 8. Outputs for the report
##########################################

# Forecast for 2025Q3 and 2025Q4
print(forecast_results)


# Model R-squared comparison
print(model_comparison)


# October 2025 question values
print(oct_values)


##########################################
# Exercise 1.4 finished
##########################################
##########################################
##########################################


##########################################
# Exercise 1.5
# Best microeconomic indicator
##########################################

##########################################
# 1. Select microeconomic questions
##########################################

# We use the following questions:
#
# Q1  = F2  Household finances, last 12 months
# Q2  = F3  Expected household finances
# Q8  = F9  Major purchases at present
# Q9  = F10 Expected major purchases
# Q10 = F11 Savings at present
# Q11 = F12 Expected savings
# Q12 = F13 Current household finances

micro_questions <- c(
  "Q1", "Q2", "Q8", "Q9",
  "Q10", "Q11", "Q12"
)


##########################################
# 2. Find microeconomic combinations
##########################################

# Create an empty vector
micro_only <- rep(
  FALSE,
  length(all_combinations)
)


# Check every combination from Exercise 1.1
for (i in 1:length(all_combinations)) {
  
  micro_only[i] <- all(
    all_combinations[[i]] %in% micro_questions
  )
  
}


# Check number of combinations
# Expected result: 127
sum(micro_only)


##########################################
# 3. Find the best microeconomic indicator
##########################################

# Use R-squared values from Exercise 1.2
micro_table <- data.frame(
  
  Indicator = combination_table$Indicator[micro_only],
  
  Questions = combination_table$Questions[micro_only],
  
  R_squared = R2[micro_only]
  
)


# Sort from highest to lowest R-squared

micro_table <- micro_table[
  order(micro_table$R_squared, decreasing = TRUE),
]


# Show the 10 best microeconomic indicators
micro_top10 <- head(micro_table, 10)

print(micro_top10)


##########################################
# 4. Show the best microeconomic indicator
##########################################

best_micro_indicator <- micro_table$Indicator[1]

best_micro_questions <- micro_table$Questions[1]

best_micro_R2 <- micro_table$R_squared[1]


# Show the results
best_micro_indicator

best_micro_questions

best_micro_R2


##########################################
# 5. Check F10 alone
##########################################

# F10 is Q9 in our dataset.
# Since it contains one question,
# it is indicator C9.

F10_R2 <- R2[
  combination_table$Indicator == "C9"
]


# Show its R-squared
F10_R2


##########################################
# 6. Compare with classmates' question set
##########################################

# Our classmates excluded F11.
# We now check the same six questions.
micro_6_questions <- c(
  "Q1", "Q2", "Q8",
  "Q9", "Q11", "Q12"
)


micro_6_only <- rep(
  FALSE,
  length(all_combinations)
)


for (i in 1:length(all_combinations)) {
  
  micro_6_only[i] <- all(
    all_combinations[[i]] %in% micro_6_questions
  )
  
}


# Expected result: 63 combinations
sum(micro_6_only)


# Create comparison table
micro_6_table <- data.frame(
  
  Indicator = combination_table$Indicator[micro_6_only],
  
  Questions = combination_table$Questions[micro_6_only],
  
  R_squared = R2[micro_6_only]
  
)


# Sort from highest to lowest
micro_6_table <- micro_6_table[
  order(micro_6_table$R_squared, decreasing = TRUE),
]


# Show best six-question-set results
head(micro_6_table, 5)


##########################################
# 7. Compare with our previous results
##########################################

comparison_15 <- data.frame(
  
  Indicator = c(
    "Best overall indicator",
    "Best microeconomic indicator",
    "F10 alone",
    "DI indicator"
  ),
  
  R_squared = round(
    c(
      best_R2,
      best_micro_R2,
      F10_R2,
      DI_R2
    ),
    3
  ),
  
  Explained_percent = round(
    c(
      best_R2,
      best_micro_R2,
      F10_R2,
      DI_R2
    ) * 100,
    1
  )
  
)


# Show comparison
print(comparison_15)


##########################################
# 8. Calculate R-squared differences
##########################################

# Best overall versus best micro
best_R2 - best_micro_R2


# Best micro versus DI
best_micro_R2 - DI_R2


##########################################
# 9. Outputs for the report
##########################################

# Best microeconomic indicator
best_micro_indicator
best_micro_questions
best_micro_R2

# Comparison with previous indicators
print(comparison_15)

# Five best microeconomic combinations
head(micro_table, 5)

# Result using classmates' six questions
sum(micro_6_only)
head(micro_6_table, 5)


##########################################
# Exercise 1.5 finished
##########################################

