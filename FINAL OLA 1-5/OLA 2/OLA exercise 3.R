##########################################
# Exercise 3.1
##########################################

b0_DI <- coef(model_DI)[1] # DI intercept
b1_DI <- coef(model_DI)[2] # DI slope
b0_DST <- coef(model_DST)[1] # DST intercept
b1_DST <- coef(model_DST)[2] # DST slope

comparison$predicted_DI <- b0_DI + b1_DI * comparison$DI_CCI # Predicted year-on-year growth from DI
comparison$predicted_DST <- b0_DST + b1_DST * comparison$DST_CCI # Predicted year-on-year growth from DST

View(comparison[, c("quarter", "real_growth", "predicted_DI", "predicted_DST")]) # Show all estimated values

library(ggplot2)

ggplot(comparison, aes(x = quarter, group = 1)) +
  geom_line(aes(y = real_growth, color = "Actual growth"), linewidth = 1) +
  geom_line(aes(y = predicted_DI, color = "DI prediction"), linewidth = 1) +
  geom_line(aes(y = predicted_DST, color = "Statistics Denmark prediction"), linewidth = 1) +
  scale_x_discrete(breaks = comparison$quarter[seq(1, nrow(comparison), by = 4)]) +
  labs(
    title = "Actual and Predicted Year-on-Year Real Consumption Growth",
    x = "Quarter",
    y = "Real growth (%)",
    color = "Series"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

##########################################
# Exercise 3.2
##########################################

comparison$residual_DI <- comparison$real_growth - comparison$predicted_DI
# Calculate DI residuals as actual growth minus predicted growth

comparison$residual_DST <- comparison$real_growth - comparison$predicted_DST
# Calculate Statistics Denmark residuals as actual growth minus predicted growth

View(comparison[, c("quarter", "real_growth", "predicted_DI", "residual_DI", "predicted_DST", "residual_DST")])
# View the actual growth, predictions and residuals for both models

library(ggplot2)
# Load ggplot2 for plotting

ggplot(comparison, aes(x = predicted_DI, y = residual_DI)) +
  # Plot DI predicted growth on the x-axis and DI residuals on the y-axis
  geom_point() +
  # Add one point for each quarter
  geom_hline(yintercept = 0, linetype = "dashed") +
  # Add a horizontal line at zero to show where prediction error is zero
  labs(title = "Residual Plot for DI", x = "Predicted Real Growth (%)", y = "Residual") +
  # Add title and axis labels
  theme_minimal()
# Use a simple plot theme

ggplot(comparison, aes(x = predicted_DST, y = residual_DST)) +
  # Plot Statistics Denmark predicted growth against its residuals
  geom_point() +
  # Add one point for each quarter
  geom_hline(yintercept = 0, linetype = "dashed") +
  # Add a horizontal line at zero
  labs(title = "Residual Plot for Statistics Denmark", x = "Predicted Real Growth (%)", y = "Residual") +
  # Add title and axis labels
  theme_minimal()
# Use a simple plot theme

##########################################
# Exercise 3.3 - RSS and TSS
##########################################

RSS_DI <- sum(comparison$residual_DI^2, na.rm = TRUE)
# Calculate RSS for the DI model by squaring all DI residuals and adding them together

RSS_DST <- sum(comparison$residual_DST^2, na.rm = TRUE)
# Calculate RSS for the Statistics Denmark model by squaring all DST residuals and adding them together


TSS_DI <- sum(
  (comparison$real_growth - mean(comparison$real_growth, na.rm = TRUE))^2,
  na.rm = TRUE
)
# Calculate TSS for the DI model as the total squared variation in actual real growth around its mean

TSS_DST <- sum(
  (comparison$real_growth - mean(comparison$real_growth, na.rm = TRUE))^2,
  na.rm = TRUE
)
# Calculate TSS for the Statistics Denmark model in the same way


round(RSS_DI, 2)
# Show DI RSS rounded to two decimals

round(TSS_DI, 2)
# Show DI TSS rounded to two decimals

round(RSS_DST, 2)
# Show Statistics Denmark RSS rounded to two decimals

round(TSS_DST, 2)
# Show Statistics Denmark TSS rounded to two decimals

##########################################
# Exercise 3.4 - Coefficient of determination R^2
##########################################

R2_DI <- 1 - RSS_DI / TSS_DI
# Calculate R-squared for the DI model

R2_DST <- 1 - RSS_DST / TSS_DST
# Calculate R-squared for the Statistics Denmark model

round(R2_DI, 3)
# Show DI R-squared rounded to three decimals

round(R2_DST, 3)
# Show Statistics Denmark R-squared rounded to three decimals


results_task3 <- data.frame(
  # Create a table with the final results
  
  Model = c("DI", "Statistics Denmark"),
  # Add the names of the two models
  
  RSS = round(c(RSS_DI, RSS_DST), 2),
  # Add RSS values
  
  TSS = round(c(TSS_DI, TSS_DST), 2),
  # Add TSS values
  
  R_squared = round(c(R2_DI, R2_DST), 3)
  # Add R-squared values
)

results_task3
# Show the final table
