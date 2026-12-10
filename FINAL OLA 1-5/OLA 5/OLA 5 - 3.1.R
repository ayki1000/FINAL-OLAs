# OLA5, Assignment 3.1: distribution of borrowing assessments
# Choose regnskaber_industri_transport_byg_5_25000_ansatte_anonym.csv.
survey_file <- file.choose()
survey <- read.csv2(
  survey_file,
  fileEncoding = "CP1252",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

# The first column holds the questionnaire response.
response <- trimws(survey[[1]])
response[response == "Dårlig"] <- "Dårlige"

danish_categories <- c(
  "Meget dårlige", "Dårlige", "Neutrale",
  "Gode", "Meget gode", "Ved ikke"
)
english_categories <- c(
  "Very poor", "Poor", "Neutral",
  "Good", "Very good", "Don't know"
)

if (anyNA(response) || any(!response %in% danish_categories)) {
  stop("The response column contains an unexpected or missing answer.")
}

counts <- as.integer(table(factor(response, levels = danish_categories)))
percent <- 100 * counts / length(response)
summary <- data.frame(
  answer = english_categories,
  number = counts,
  percent = round(percent, 1)
)
print(summary, row.names = FALSE)
cat("Total responses:", sum(counts), "\n")

png("OLA5_3_1_distribution.png", width = 1800, height = 1000, res = 170)
par(mar = c(7, 6, 5, 2), family = "sans")
bars <- barplot(
  counts,
  names.arg = english_categories,
  col = c("#AFC4D7", "#8BAAC5", "#6695BD", "#286A9A", "#194A76", "#A7AEB8"),
  border = NA,
  ylim = c(0, max(counts) * 1.18),
  las = 1,
  cex.names = 0.9,
  ylab = "Number of responses",
  main = "Opportunities to borrow money for the company",
  sub = paste("Dataset responses, n =", length(response))
)
text(
  bars,
  counts + max(counts) * 0.035,
  labels = sprintf("%s (%.1f%%)", format(counts, big.mark = ","), percent),
  cex = 0.78
)
box(bty = "l", col = "#8BA2B5")
dev.off()
cat("Chart saved at:", normalizePath("OLA5_3_1_distribution.png"), "\n")

