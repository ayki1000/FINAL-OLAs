# OLA5, Assignment 3.3: median employees by borrowing assessment.
# Select the anonymized questionnaire CSV when prompted.
survey <- read.csv2(
  file.choose(),
  fileEncoding = "CP1252",
  check.names = FALSE,
  stringsAsFactors = FALSE
)

answer <- trimws(survey[[1]])
employees <- as.numeric(survey[["Antal ansatte Cvr-nr."]])

group <- ifelse(
  answer %in% c("Meget dårlige", "Dårlige", "Dårlig"),
  "Poor or very poor",
  ifelse(
    answer == "Neutrale", "Neutral",
    ifelse(answer %in% c("Gode", "Meget gode"), "Good or very good", NA_character_)
  )
)

valid <- !is.na(group) & !is.na(employees)
group_levels <- c("Poor or very poor", "Neutral", "Good or very good")
group <- factor(group[valid], levels = group_levels)
employees <- employees[valid]

stopifnot(length(employees) == 4433, all(employees > 0))
sample_size <- as.integer(table(group))
medians <- vapply(
  group_levels,
  function(label) median(employees[group == label]),
  numeric(1)
)

print(data.frame(
  assessment = group_levels,
  number = sample_size,
  median_employees = medians
), row.names = FALSE)

png("OLA5_3_3_employees_by_assessment.png", width = 1800, height = 1000, res = 170)
par(mar = c(9, 6, 5, 2), family = "sans")
bars <- barplot(
  medians,
  names.arg = c("Poor or\nvery poor", "Neutral", "Good or\nvery good"),
  col = c("#9A6474", "#B9C9D4", "#24577F"),
  border = NA,
  ylim = c(0, max(medians) * 1.22),
  ylab = "Median number of employees",
  main = "Company size by borrowing assessment",
  las = 1,
  cex.names = 0.9
)
text(bars, medians + 1, labels = medians, font = 2, cex = 1.1)
mtext(paste0("n = ", sample_size), side = 1, at = bars, line = 4, cex = 0.85)
box(bty = "l", col = "#8BA2B5")
dev.off()
cat("Chart saved at:", normalizePath("OLA5_3_3_employees_by_assessment.png"), "\n")
