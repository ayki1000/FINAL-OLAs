##################################################
# OLA 4 - Exercise 2.2
# Generate SQL INSERT statements for Bilbasen
##################################################

# 1. Select the CSV created in Exercise 1.1
# In the file window, choose OLA4_1_1_Bilbasen.csv
bilbasen <- read.csv(file.choose(), stringsAsFactors = FALSE,
                     fileEncoding = "UTF-8")

# 2. Check that the correct CSV was selected
needed <- c("car_id", "make", "model", "model_variant",
            "displacement", "registration", "year", "fuel",
            "link", "price", "mileage", "description",
            "seller_type", "dealer_logo", "city", "region",
            "scrape_date")
if (!all(needed %in% names(bilbasen))) {
  stop("This is not the final CSV from Exercise 1.1.")
}
if (anyDuplicated(bilbasen$car_id)) {
  stop("The CSV contains duplicate car IDs.")
}

# 3. Helpers: add SQL quotes, and handle missing values
sql_text <- function(x) {
  if (is.na(x) || as.character(x) == "") return("NULL")
  x <- as.character(x)
  x <- gsub("\\", "\\\\", x, fixed = TRUE)
  x <- gsub("'", "''", x, fixed = TRUE)
  paste0("'", x, "'")
}

sql_number <- function(x) {
  if (is.na(x)) return("NULL")
  as.character(x)
}

# 4. Start the SQL script
statements <- c(
  "USE ola4_bilbasen;",
  "SET NAMES utf8mb4;",
  "START TRANSACTION;"
)

# 5. Insert unique models first (foreign-key requirement)
model_rows <- unique(bilbasen[, c("make", "model")])
for (i in seq_len(nrow(model_rows))) {
  x <- model_rows[i, ]
  values <- c(sql_text(x$make), sql_text(x$model))
  statements <- c(statements, paste0(
    "INSERT INTO models (make, model) VALUES (",
    paste(values, collapse = ", "), ");"
  ))
}

# 6. Insert individual cars
for (i in seq_len(nrow(bilbasen))) {
  x <- bilbasen[i, ]
  values <- c(
    sql_text(x$car_id), sql_text(x$make), sql_text(x$model),
    sql_text(x$model_variant), sql_number(x$displacement),
    sql_text(x$registration), sql_number(x$year),
    sql_text(x$fuel), sql_text(x$link), "FALSE"
  )
  statements <- c(statements, paste0(
    "INSERT INTO cars (carid, make, model, model_variant, ",
    "displacement, registration, year, fuel, link, sold) VALUES (",
    paste(values, collapse = ", "), ");"
  ))
}

# 7. Insert first observations into price_history
for (i in seq_len(nrow(bilbasen))) {
  x <- bilbasen[i, ]
  values <- c(
    sql_text(x$car_id), sql_text(x$scrape_date),
    sql_number(x$price), sql_number(x$mileage),
    sql_text(x$description), sql_text(x$seller_type),
    sql_text(x$dealer_logo), sql_text(x$city), sql_text(x$region)
  )
  statements <- c(statements, paste0(
    "INSERT INTO price_history (carid, scrapedate, price, mileage, ",
    "description, seller_type, dealer_logo, city, region) VALUES (",
    paste(values, collapse = ", "), ");"
  ))
}

# 8. Finish transaction, save to a .sql file
statements <- c(statements, "COMMIT;")
output_file <- file.path(getwd(), "OLA4_2_2_insert.sql")
writeLines(statements, output_file, useBytes = TRUE)

cat("Cars in CSV:", nrow(bilbasen), "\n")
cat("Unique models:", nrow(model_rows), "\n")
cat("SQL INSERT statements:", length(statements) - 4, "\n")
cat("SQL file saved here:", output_file, "\n")
cat("File exists:", file.exists(output_file), "\n")

