##########################################
# Exercise 2.1
##########################################

library(dkstat)


##########################################
# Household consumption
##########################################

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

# Keep 1999Q1 to 2023Q3
cons <- cons[
  cons$TID >= "1999Q1" &
    cons$TID <= "2023Q3",
]

cons <- cons[order(cons$TID), ]


# Calculate year-on-year real growth
# Compare each quarter with the same quarter one year earlier

cons$real_growth <- NA

cons$real_growth[5:nrow(cons)] <-
  (
    cons$value[5:nrow(cons)] /
      cons$value[1:(nrow(cons) - 4)] - 1
  ) * 100

cons$quarter <- cons$TID



##########################################
# Consumer confidence data
##########################################

cci_meta <- dst_meta("FORV1", lang = "en")
cci_meta$variables
str(cci_meta$values)



##########################################
# DI consumer confidence indicator
##########################################

DI_questions <- c(
  "Financial situation of the household over the last 12 months",
  "General economic situation of the country over the last 12 months",
  "Major purchases at present",
  "Major purchases over the next 12 months"
)


DI_raw <- dst_get_data(
  "FORV1",
  query = list(
    INDIKATOR = DI_questions,
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)


# Keep January 2000 to September 2023

DI_raw <- DI_raw[
  DI_raw$TID >= "2000M01" &
    DI_raw$TID <= "2023M09",
]


# Extract month number

DI_raw$month <-
  as.numeric(substr(DI_raw$TID, 6, 7))


# Convert months into quarters

DI_raw$quarter <- paste0(
  substr(DI_raw$TID, 1, 4),
  "Q",
  (DI_raw$month - 1) %/% 3 + 1
)


# First:
# Calculate the quarterly average for each DI question

DI_questions_q <- aggregate(
  value ~ INDIKATOR + quarter,
  data = DI_raw,
  FUN = mean,
  na.rm = TRUE
)


# Second:
# Average the four DI questions together

DI_q <- aggregate(
  value ~ quarter,
  data = DI_questions_q,
  FUN = mean,
  na.rm = TRUE
)

names(DI_q)[2] <- "DI_CCI"



##########################################
# Statistics Denmark consumer confidence
##########################################

DST_raw <- dst_get_data(
  "FORV1",
  query = list(
    INDIKATOR = "Consumer confidence indicator",
    Tid = "*"
  ),
  lang = "en",
  parse_dst_tid = FALSE
)


# Keep January 2000 to September 2023

DST_raw <- DST_raw[
  DST_raw$TID >= "2000M01" &
    DST_raw$TID <= "2023M09",
]


# Extract month

DST_raw$month <-
  as.numeric(substr(DST_raw$TID, 6, 7))


# Convert months into quarters

DST_raw$quarter <- paste0(
  substr(DST_raw$TID, 1, 4),
  "Q",
  (DST_raw$month - 1) %/% 3 + 1
)


# Calculate quarterly average

DST_q <- aggregate(
  value ~ quarter,
  data = DST_raw,
  FUN = mean,
  na.rm = TRUE
)

names(DST_q)[2] <- "DST_CCI"



##########################################
# Average Q3 and Q4 across all years
##########################################

average_Q3_Q4 <- data.frame(
  
  Indicator = c(
    "DI",
    "DI",
    "Statistics Denmark",
    "Statistics Denmark"
  ),
  
  Quarter = c(
    "Q3",
    "Q4",
    "Q3",
    "Q4"
  ),
  
  Average = c(
    
    mean(
      DI_q$DI_CCI[
        grepl("Q3$", DI_q$quarter)
      ],
      na.rm = TRUE
    ),
    
    mean(
      DI_q$DI_CCI[
        grepl("Q4$", DI_q$quarter)
      ],
      na.rm = TRUE
    ),
    
    mean(
      DST_q$DST_CCI[
        grepl("Q3$", DST_q$quarter)
      ],
      na.rm = TRUE
    ),
    
    mean(
      DST_q$DST_CCI[
        grepl("Q4$", DST_q$quarter)
      ],
      na.rm = TRUE
    )
  )
)


# Show Q3 and Q4 averages

average_Q3_Q4



##########################################
# Merge consumption + DI + DST
##########################################

comparison <- merge(
  cons[, c("quarter", "real_growth")],
  DI_q,
  by = "quarter"
)

comparison <- merge(
  comparison,
  DST_q,
  by = "quarter"
)

comparison <- comparison[
  comparison$quarter >= "2000Q1",
]


View(comparison)



##########################################
# Correlations
##########################################

cor_DI <- cor(
  comparison$real_growth,
  comparison$DI_CCI,
  use = "complete.obs"
)

cor_DST <- cor(
  comparison$real_growth,
  comparison$DST_CCI,
  use = "complete.obs"
)


cor_DI
cor_DST



##########################################
# Linear regressions
##########################################

model_DI <- lm(
  real_growth ~ DI_CCI,
  data = comparison
)

model_DST <- lm(
  real_growth ~ DST_CCI,
  data = comparison
)



##########################################
# Compare correlation and R-squared
##########################################

results <- data.frame(
  
  Indicator = c(
    "DI",
    "Statistics Denmark"
  ),
  
  Correlation = c(
    cor_DI,
    cor_DST
  ),
  
  R_squared = c(
    summary(model_DI)$r.squared,
    summary(model_DST)$r.squared
  )
)


results



##########################################
# Exercise 2.2
##########################################


##########################################
# DI indicator for 2023Q3
##########################################

q3_2023_DI <- DI_q[
  DI_q$quarter == "2023Q3",
]


forecast_DI_2023Q3 <- predict(
  model_DI,
  newdata = q3_2023_DI
)



##########################################
# Statistics Denmark indicator for 2023Q3
##########################################

q3_2023_DST <- DST_q[
  DST_q$quarter == "2023Q3",
]


forecast_DST_2023Q3 <- predict(
  model_DST,
  newdata = q3_2023_DST
)



##########################################
# Show both forecasts
##########################################

forecasts_2023Q3 <- data.frame(
  
  Indicator = c(
    "DI",
    "Statistics Denmark"
  ),
  
  Forecast_real_growth = c(
    forecast_DI_2023Q3,
    forecast_DST_2023Q3
  )
)


forecasts_2023Q3



##########################################
# 2.3 and 2.4 answered in report
##########################################