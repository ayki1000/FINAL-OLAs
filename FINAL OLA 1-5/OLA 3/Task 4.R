
##########################################
# OLA 3 - Exercise 4.1
# Stability of our consumer confidence indicator
##########################################


##########################################
# 1. Prepare the data
##########################################

# Use the same 102 quarters as Exercise 1.2.
# Y = real household consumption growth.
# X = all 4095 indicators.

y_stabil <- y

x_stabil <- as.matrix(
  indicator_data[, -1]
)

quarters_stabil <- indicator_data$quarter


# Our best indicator was C3264.
# Keep this indicator throughout the analysis.

chosen_indicator <- "C3264"

chosen_number <- which(
  colnames(x_stabil) == chosen_indicator
)


# Check the data

chosen_indicator

nrow(x_stabil)

ncol(x_stabil)

head(quarters_stabil, 1)

tail(quarters_stabil, 1)


##########################################
# 2. Set up the stability tests
##########################################

# Keep at least 20 quarters in each test.

n <- length(y_stabil)

min_quarters <- 20

iterations <- n - min_quarters + 1


##########################################
# 3. TEST 1
# Remove quarters from the end
##########################################

end_results <- data.frame(
  Quarters = rep(NA, iterations),
  R_squared = rep(NA, iterations),
  Rank = rep(NA, iterations)
)


for (i in 1:iterations) {
  
  # Remove one more quarter from the end
  
  rows <- 1:(n - i + 1)
  
  
  # R-squared for all 4095 indicators
  # For simple regression, R2 = correlation^2
  
  current_R2 <- as.numeric(
    cor(
      x_stabil[rows, , drop = FALSE],
      y_stabil[rows]
    )
  )^2
  
  
  # Save C3264's R-squared and rank
  
  end_results$Quarters[i] <- length(rows)
  
  end_results$R_squared[i] <-
    current_R2[chosen_number]
  
  end_results$Rank[i] <-
    rank(-current_R2)[chosen_number]
  
}


# Show results

head(end_results)

tail(end_results)


##########################################
# 4. TEST 2
# Remove quarters from the beginning
##########################################

start_results <- data.frame(
  Quarters = rep(NA, iterations),
  R_squared = rep(NA, iterations),
  Rank = rep(NA, iterations)
)


for (i in 1:iterations) {
  
  # Remove one more quarter from the start
  
  rows <- i:n
  
  
  # Calculate R-squared for all indicators
  
  current_R2 <- as.numeric(
    cor(
      x_stabil[rows, , drop = FALSE],
      y_stabil[rows]
    )
  )^2
  
  
  # Save C3264's results
  
  start_results$Quarters[i] <- length(rows)
  
  start_results$R_squared[i] <-
    current_R2[chosen_number]
  
  start_results$Rank[i] <-
    rank(-current_R2)[chosen_number]
  
}


# Show results

head(start_results)

tail(start_results)


##########################################
# 5. TEST 3
# Remove quarters from both ends
##########################################

iterations_both <- floor(
  (n - min_quarters) / 2
) + 1


both_results <- data.frame(
  Quarters = rep(NA, iterations_both),
  R_squared = rep(NA, iterations_both),
  Rank = rep(NA, iterations_both)
)


for (i in 1:iterations_both) {
  
  # Remove quarters from the beginning
  # and the end simultaneously
  
  rows <- i:(n - i + 1)
  
  
  # Calculate R-squared for all indicators
  
  current_R2 <- as.numeric(
    cor(
      x_stabil[rows, , drop = FALSE],
      y_stabil[rows]
    )
  )^2
  
  
  # Save C3264's results
  
  both_results$Quarters[i] <- length(rows)
  
  both_results$R_squared[i] <-
    current_R2[chosen_number]
  
  both_results$Rank[i] <-
    rank(-current_R2)[chosen_number]
  
}


# Show results

head(both_results)

tail(both_results)


##########################################
# 6. Compare the three stability tests
##########################################

# Summarise the lowest, median and
# highest R-squared values.

stability_summary <- data.frame(
  
  Test = c(
    "Remove from end",
    "Remove from beginning",
    "Remove from both ends"
  ),
  
  Minimum_R2 = round(c(
    min(end_results$R_squared),
    min(start_results$R_squared),
    min(both_results$R_squared)
  ), 3),
  
  Median_R2 = round(c(
    median(end_results$R_squared),
    median(start_results$R_squared),
    median(both_results$R_squared)
  ), 3),
  
  Maximum_R2 = round(c(
    max(end_results$R_squared),
    max(start_results$R_squared),
    max(both_results$R_squared)
  ), 3),
  
  Best_rank = c(
    min(end_results$Rank),
    min(start_results$Rank),
    min(both_results$Rank)
  ),
  
  Median_rank = c(
    median(end_results$Rank),
    median(start_results$Rank),
    median(both_results$Rank)
  ),
  
  Worst_rank = c(
    max(end_results$Rank),
    max(start_results$Rank),
    max(both_results$Rank)
  )
  
)


# Show the summary

print(stability_summary)


##########################################
# 7. Plot the stability results
##########################################

# Show how C3264's R-squared changes
# when the analysis period becomes shorter.

plot(
  end_results$Quarters,
  end_results$R_squared,
  type = "l",
  col = "steelblue",
  lwd = 2,
  ylim = c(0, 1),
  xlab = "Number of quarters",
  ylab = "R-squared",
  main = "Stability of indicator C3264"
)


# Add Test 2

lines(
  start_results$Quarters,
  start_results$R_squared,
  col = "darkgreen",
  lwd = 2
)


# Add Test 3

lines(
  both_results$Quarters,
  both_results$R_squared,
  col = "orange",
  lwd = 2
)


# Add legend

legend(
  "topright",
  legend = c(
    "Remove from end",
    "Remove from beginning",
    "Remove from both ends"
  ),
  col = c(
    "steelblue",
    "darkgreen",
    "orange"
  ),
  lty = 1,
  lwd = 2
)


##########################################
# 8. Compare short-term variation with DI
##########################################

# Same supplementary method as classmates.
#
# Standardise both indicators.
# Calculate changes from quarter to quarter.
# Compare standard deviations of the changes.

our_values <- indicator_data$C3264

DI_values <- (
  indicator_data$C1 +
    indicator_data$C3 +
    indicator_data$C8 +
    indicator_data$C9
) / 4


# Standardise the two indicators

our_standard <- as.numeric(
  scale(our_values)
)

DI_standard <- as.numeric(
  scale(DI_values)
)


# Calculate short-term variation

our_variation <- sd(
  diff(our_standard)
)

DI_variation <- sd(
  diff(DI_standard)
)


# Create comparison table

variation_comparison <- data.frame(
  
  Indicator = c(
    "Our indicator C3264",
    "DI indicator"
  ),
  
  R_squared = round(
    c(best_R2, DI_R2),
    3
  ),
  
  Short_term_variation = round(
    c(our_variation, DI_variation),
    3
  )
  
)


# Show comparison

print(variation_comparison)


##########################################
# 9. Outputs for the report
##########################################

# SCREENSHOT 1
# Data and number of indicators

chosen_indicator

nrow(x_stabil)

ncol(x_stabil)

head(quarters_stabil, 1)

tail(quarters_stabil, 1)


# SCREENSHOT 2
# Summary of all three tests

print(stability_summary)


# SCREENSHOT 3
# Compare our indicator with DI

print(variation_comparison)


##########################################
# Exercise 4.1 finished
##########################################

