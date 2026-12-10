library(dkstat)

##########################################
# Exercise 4.1 - Consumer confidence
##########################################

DST_1996 <- dst_get_data(
  "FORV1",
  query = list(
    INDIKATOR = "Consumer confidence indicator",
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)
# Retrieve Statistics Denmark's consumer confidence indicator

DST_1996 <- DST_1996[DST_1996$TID >= "1996M01", ]

# Keep observations from January 1996 to today

DST_1996$month <- as.numeric(substr(DST_1996$TID, 6, 7))
# Extract the month number from the time variable

DST_1996$quarter <- paste0(
  substr(DST_1996$TID, 1, 4),
  "Q",
  (DST_1996$month - 1) %/% 3 + 1
)
# Convert each month into its corresponding quarter

DST_quarterly_1996 <- aggregate(
  value ~ quarter,
  data = DST_1996,
  FUN = mean,
  na.rm = TRUE
)
# Calculate the average consumer confidence indicator for each quarter

names(DST_quarterly_1996)[2] <- "DST_CCI"
# Rename the quarterly consumer confidence variable

View(DST_quarterly_1996)
# View the quarterly dataset


library(ggplot2)
# Load ggplot2 for plotting

ggplot(DST_quarterly_1996, aes(x = quarter, y = DST_CCI, group = 1)) +
  # Plot quarter on the x-axis and consumer confidence on the y-axis
  geom_line(linewidth = 1) +
  # Draw the consumer confidence development as a line
  geom_hline(yintercept = 0, linetype = "dashed") +
  # Add a horizontal line at zero
  scale_x_discrete(
    breaks = DST_quarterly_1996$quarter[
      seq(1, nrow(DST_quarterly_1996), by = 4)
    ]
  ) +
  # Show approximately one x-axis label per year
  labs(
    title = "Statistics Denmark Consumer Confidence Indicator",
    x = "Quarter",
    y = "Consumer Confidence Indicator"
  ) +
  # Add title and axis labels
  theme_minimal() +
  # Use a simple plot theme
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.text.x = element_text(angle = 45, hjust = 1)
  )
# Make the title and x-axis labels easier to read


most_optimistic <- DST_quarterly_1996[
  which.max(DST_quarterly_1996$DST_CCI),
]
# Find the quarter with the highest consumer confidence

least_optimistic <- DST_quarterly_1996[
  which.min(DST_quarterly_1996$DST_CCI),
]
# Find the quarter with the lowest consumer confidence

most_optimistic
# Show when consumers were most optimistic

least_optimistic
# Show when consumers were least optimistic


##########################################
# Exercise 4.2 - Average of sub-question
##########################################

major_raw <- dst_get_data(
  "FORV1",
  query = list(
    INDIKATOR = "Major purchases at present",
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)
# Retrieve the sub-question about whether it is a good time to make major purchases


major_raw <- major_raw[
  major_raw$TID >= "2000M01" &
    major_raw$TID <= "2023M09",
]
# Keep only the period from 2000Q1 through 2023Q3

major_raw$month <- as.numeric(substr(major_raw$TID, 6, 7))
# Extract the month number

major_raw$quarter <- paste0(
  substr(major_raw$TID, 1, 4),
  "Q",
  (major_raw$month - 1) %/% 3 + 1
)
# Convert months into quarters

major_quarterly <- aggregate(
  value ~ quarter,
  data = major_raw,
  FUN = mean,
  na.rm = TRUE
)
# Calculate the average value for each quarter

names(major_quarterly)[2] <- "major_purchases"
# Rename the value column

View(major_quarterly)
# View the quarterly data

average_major_purchases <- mean(
  major_quarterly$major_purchases,
  na.rm = TRUE
)
# Calculate the average from 2000Q1 through 2023Q3

round(average_major_purchases, 2)
# Show the final average



##########################################
# Exercise 4.3 - The 11 consumption groups
##########################################

cons11_meta <- dst_meta("NAHC21", lang = "en")
# Retrieve metadata for the 11 household consumption groups

cons11_meta$variables
# View the variables in the table

str(cons11_meta$values)
# View the possible values for each variable


cons11_raw <- dst_get_data(
  "NAHC21",
  query = list(
    FORMAAAL = "*",
    PRISENHED = "2020-prices, chained values",
    Tid = c("2020", "2022", "2023")
  ),
  lang = "en",
  parse_dst_tid = FALSE
)
# Retrieve all 11 consumption groups for 2020, 2022 and 2023
# using real values measured in 2020-prices


cons11 <- cons11_raw[
  cons11_raw$FORMAAAL != "CPT Total",
]
# Remove the total category because we only want the individual consumption groups


cons11$FORMAAAL <- sub(
  "^[A-Z]{3} ",
  "",
  cons11$FORMAAAL
)
# Remove the CPT code in front of each consumption-group name


View(cons11)
# View the cleaned dataset


##########################################
# Which group was largest in 2022?
##########################################

cons2022 <- cons11[
  cons11$TID == "2022",
]
# Keep only consumption data from 2022


largest_2022 <- cons2022[
  which.max(cons2022$value),
]
# Find the consumption group with the highest value in 2022


largest_2022
# Show the result


##########################################
# Which group increased most 2020-2023?
##########################################

cons2020 <- cons11[
  cons11$TID == "2020",
]
# Keep only consumption data from 2020


cons2023 <- cons11[
  cons11$TID == "2023",
]
# Keep only consumption data from 2023


change_2020_2023 <- merge(
  cons2020[, c("FORMAAAL", "value")],
  cons2023[, c("FORMAAAL", "value")],
  by = "FORMAAAL"
)
# Match the 2020 and 2023 values by consumption group


names(change_2020_2023)[2:3] <- c(
  "consumption_2020",
  "consumption_2023"
)
# Rename the value columns


change_2020_2023$increase <-
  change_2020_2023$consumption_2023 -
  change_2020_2023$consumption_2020
# Calculate the increase from 2020 to 2023 for each group


View(change_2020_2023)
# View the calculated changes


largest_increase <- change_2020_2023[
  which.max(change_2020_2023$increase),
]
# Find the consumption group with the largest increase


largest_increase
# Show the result


##########################################
# Exercise 4.4 - 22 simple linear regressions
##########################################

cons11q_meta <- dst_meta("NKHC21", lang = "en")
# Retrieve metadata for the quarterly 11 consumption groups

cons11q_meta$variables
# View the variables

str(cons11q_meta$values)
# View the possible values


cons11q <- dst_get_data(
  "NKHC21",
  query = list(
    FORMAAAL = "*",
    PRISENHED = "2020-prices, chained values",
    SÆSON = "Seasonally adjusted",
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)
# Retrieve quarterly real consumption for all consumption groups


cons11q <- cons11q[
  cons11q$TID >= "1999Q1" &
    cons11q$TID <= "2023Q2",
]
# Keep data from 1999Q1 because one extra year is needed to calculate year-on-year growth


cons11q <- cons11q[
  cons11q$FORMAAAL != "CPT Total",
]
# Remove the total category


cons11q$FORMAAAL <- sub(
  "^[A-Z]{3} ",
  "",
  cons11q$FORMAAAL
)
# Remove the CPT code in front of the consumption-group names


cons11q <- cons11q[
  order(cons11q$FORMAAAL, cons11q$TID),
]
# Sort the data by consumption group and quarter


cons11q$real_growth <- NA
# Create an empty column for year-on-year real growth


consumption_groups <- unique(cons11q$FORMAAAL)
# Store the names of the 11 consumption groups


for (group in consumption_groups) {
  # Repeat the calculation for each consumption group
  
  group_data <- cons11q[
    cons11q$FORMAAAL == group,
  ]
  # Select one consumption group
  
  group_data$real_growth[5:nrow(group_data)] <-
    (
      group_data$value[5:nrow(group_data)] /
        group_data$value[1:(nrow(group_data) - 4)]
      - 1
    ) * 100
  # Calculate year-on-year real growth by comparing with the same quarter one year earlier
  
  cons11q$real_growth[
    cons11q$FORMAAAL == group
  ] <- group_data$real_growth
  # Put the calculated growth values back into the main dataset
}


cons11_reg <- cons11q[
  cons11q$TID >= "2000Q1" &
    cons11q$TID <= "2023Q2",
]
# Keep only the regression period required in the assignment


cons11_reg$quarter <- cons11_reg$TID
# Create a quarter variable for matching with the confidence indicators


cons11_reg <- merge(
  cons11_reg,
  DI_q,
  by = "quarter"
)
# Add the DI consumer confidence indicator


cons11_reg <- merge(
  cons11_reg,
  DST_q,
  by = "quarter"
)
# Add the Statistics Denmark consumer confidence indicator


View(cons11_reg)
# View the complete regression dataset

##########################################
# Run the 22 regressions
##########################################

consumption_groups <- unique(cons11_reg$FORMAAAL)
# Get the 11 consumption groups


summary_DI <- list()
# Create an empty list for the 11 DI regression summaries

summary_DST <- list()
# Create an empty list for the 11 Statistics Denmark regression summaries


for (i in 1:length(consumption_groups)) {
  # Repeat the regressions for every consumption group
  
  group <- consumption_groups[i]
  # Select the current consumption group
  
  group_data <- cons11_reg[
    cons11_reg$FORMAAAL == group,
  ]
  # Keep observations for that consumption group
  
  
  model_DI_4_4 <- lm(
    real_growth ~ DI_CCI,
    data = group_data
  )
  # Run a simple linear regression using the DI indicator
  
  
  model_DST_4_4 <- lm(
    real_growth ~ DST_CCI,
    data = group_data
  )
  # Run a simple linear regression using the Statistics Denmark indicator
  
  
  summary_DI[[i]] <- summary(model_DI_4_4)
  # Save the DI regression summary in the DI list
  
  summary_DST[[i]] <- summary(model_DST_4_4)
  # Save the Statistics Denmark regression summary in the DST list
}


names(summary_DI) <- consumption_groups
# Give each DI result the name of its consumption group

names(summary_DST) <- consumption_groups
# Give each Statistics Denmark result the name of its consumption group


names(summary_DI)
# Show the 11 DI regression names

names(summary_DST)
# Show the 11 Statistics Denmark regression names

##########################################
# Collect regression results
##########################################

results_4_4 <- data.frame(
  Consumption_group = consumption_groups,
  DI_coefficient = NA,
  DI_p_value = NA,
  DI_R_squared = NA,
  DST_coefficient = NA,
  DST_p_value = NA,
  DST_R_squared = NA
)
# Create an empty results table


for (i in 1:length(consumption_groups)) {
  # Repeat for all 11 groups
  
  results_4_4$DI_coefficient[i] <-
    summary_DI[[i]]$coefficients["DI_CCI", "Estimate"]
  # Save the DI slope coefficient
  
  results_4_4$DI_p_value[i] <-
    summary_DI[[i]]$coefficients["DI_CCI", "Pr(>|t|)"]
  # Save the DI p-value
  
  results_4_4$DI_R_squared[i] <-
    summary_DI[[i]]$r.squared
  # Save the DI R-squared
  
  
  results_4_4$DST_coefficient[i] <-
    summary_DST[[i]]$coefficients["DST_CCI", "Estimate"]
  # Save the Statistics Denmark slope coefficient
  
  results_4_4$DST_p_value[i] <-
    summary_DST[[i]]$coefficients["DST_CCI", "Pr(>|t|)"]
  # Save the Statistics Denmark p-value
  
  results_4_4$DST_R_squared[i] <-
    summary_DST[[i]]$r.squared
  # Save the Statistics Denmark R-squared
}


View(results_4_4)
# View all regression results

