##########################################
# Exercise 1.1
##########################################
library(dkstat)

dfpopulation_postnr <- dst_meta("POSTNR1")
# Get metadata for POSTNR1
dfpopulation_postnr$variables
# Show available variables
str(dfpopulation_postnr$values)
# Show possible values

dfrequest1 <- list(PNR20 = "*", `KØN` = "I alt", ALDER = "Alder i alt", Tid = "2026")
# Select all postcodes and total population for 2026
dfpost <- dst_get_data("POSTNR1", query = dfrequest1)
# Download requested data

dfpost$postnr <- sub("^([0-9]{4}).*$", "\\1", dfpost$PNR20)
# Extract four-digit postcode
dfpost <- dfpost[grepl("^[0-9]{4}$", dfpost$postnr), ]
# Keep valid postcodes
names(dfpost)[names(dfpost) == "value"] <- "population"
# Rename value to population
dfpost <- dfpost[dfpost$population > 0, ]
# Remove population values of zero or below


##########################################
# Exercise 1.2
##########################################
by_breaks <- c(0, 1000, 5000, 20000, 100000, Inf)
# Define population intervals
by_labels <- c("village", "small town", "ordinary town", "larger town", "major city")
# Define category names


##########################################
# Exercise 1.3
##########################################
housing <- read.csv("https://gist.githubusercontent.com/ayki1000/03cdebe8d2d50a16ef6c2fcd4802c6fd/raw/a2f8319a3277cfb822af5eb0962b8e486818866d/boligsiden.csv")
# Load housing data
housing <- housing[, c("postnr", "by", "pris", "kvmpris")]
# Keep relevant variables
housing <- housing[!is.na(housing$postnr) & !is.na(housing$by), ]
# Remove missing postcode or city

housing$postnr <- sprintf("%04d", as.integer(housing$postnr))
# Standardize housing postcodes
dfpost$postnr <- sprintf("%04d", as.integer(dfpost$postnr))
# Standardize POSTNR1 postcodes

housing$by <- tolower(housing$by)
# Make city names lowercase
housing$by <- gsub("æ", "ae", housing$by)
# Replace æ
housing$by <- gsub("ø", "oe", housing$by)
# Replace ø
housing$by <- gsub("å", "aa", housing$by)
# Replace å

postnr_by <- unique(housing[, c("postnr", "by")])
# Create unique postcode-city combinations
sum(duplicated(postnr_by$postnr))
# Check if a postcode is connected to several cities

dfpost_city <- merge(dfpost[, c("postnr", "population")], postnr_by, by = "postnr")
# Add housing city names to POSTNR1
dfby <- aggregate(population ~ by, data = dfpost_city, FUN = sum)
# Sum postcode populations for each city

dfby$bycat <- cut(dfby$population, breaks = by_breaks, labels = by_labels, right = FALSE)
# Categorize cities using the intervals defined in Exercise 1.2
table(dfby$bycat)
# Count cities in each category
View(dfby)

housing_merge <- merge(housing, dfby[, c("by", "bycat")], by = "by", all.x = TRUE)
# Add city category to housing data
View(housing_merge)


##########################################
# Exercise 1.4
##########################################
library(ggplot2)

kvmpris_bycat <- aggregate(kvmpris ~ bycat, data = housing_merge, FUN = mean)
# Calculate average square-meter price by category

ggplot(kvmpris_bycat, aes(x = bycat, y = kvmpris, fill = bycat)) +
  geom_col() +
  geom_jitter(data = housing_merge[!is.na(housing_merge$bycat), ], aes(x = bycat, y = kvmpris), inherit.aes = FALSE, width = 0.15, size = 1, alpha = 0.35) +
  geom_label(aes(label = paste0(round(kvmpris, 1), "K")), vjust = -0.5, fontface = "bold", fill = "white", size = 4) +
  scale_fill_manual(values = c("village" = "#D6EAF8", "small town" = "#AED6F1", "ordinary town" = "#85C1E9", "larger town" = "#5DADE2", "major city" = "#08306B")) +
  scale_y_continuous(breaks = seq(0, 100, by = 10), limits = c(0, 100)) +
  labs(title = "Average kvm2 per By Category", x = "ByCategory", y = "DKK in Thousands (K)", fill = "Bytype") +
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold", size = 24),
    axis.title.x = element_text(face = "bold", size = 18),
    axis.title.y = element_text(face = "bold", size = 18),
    axis.text.x = element_text(face = "bold", size = 11),
    legend.title = element_text(face = "bold", size = 16),
    legend.text = element_text(size = 14)
  )
