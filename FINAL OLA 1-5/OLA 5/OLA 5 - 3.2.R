library(ordinal)

survey <- read.csv2(
  file.choose(),
  fileEncoding = "CP1252",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

answers <- trimws(survey[[1]])
answers[answers == "Dårlig"] <- "Dårlige"

industry_code <- as.integer(
  substr(survey[["Branchekode primær"]], 1, 2)
)

industry <- ifelse(
  industry_code %in% 10:33, "Manufacturing",
  ifelse(
    industry_code %in% 41:43, "Construction",
    ifelse(
      industry_code %in% 49:53,
      "Transport and storage",
      "Other"
    )
  )
)

keep <- answers != "Ved ikke"

clm_data <- data.frame(
  assessment = ordered(
    answers[keep],
    levels = c(
      "Meget dårlige", "Dårlige", "Neutrale",
      "Gode", "Meget gode"
    )
  ),
  log2_employees = log2(
    as.numeric(survey[["Antal ansatte Cvr-nr."]][keep])
  ),
  industry = factor(
    industry[keep],
    levels = c(
      "Construction", "Manufacturing",
      "Transport and storage", "Other"
    )
  )
)

cat("Rows for model:", nrow(clm_data), "\n")
print(table(clm_data$industry))
cat(
  "ordinal package installed:",
  requireNamespace("ordinal", quietly = TRUE),
  "\n"
)

borrowing_model <- clm(
  assessment ~ log2_employees + industry,
  data = clm_data,
  link = "logit"
)

summary(borrowing_model)
