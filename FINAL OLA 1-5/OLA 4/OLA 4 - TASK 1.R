
##########################################
# OLA 4 - Exercise 1.1
# Web scraping VW petrol cars from Bilbasen
##########################################

library(chromote)
library(rvest)
library(stringr)
library(jsonlite)


##########################################
# 1. Select car category
##########################################

# VW petrol cars
# Leasing excluded

link <- "https://www.bilbasen.dk/brugt/bil/vw?fuel=1&includeengroscvr=true&includeleasing=false"


# Number of pages
# Start with two pages to test the code.
# Increase only after checking the results
# and confirming approved automated access.

number_of_pages <- 2


##########################################
# 2. Create a Chrome session
##########################################

b <- ChromoteSession$new()


##########################################
# 3. Create an empty data frame
##########################################

bilbasen_cars <- data.frame()


##########################################
# 4. Loop through the result pages
##########################################

for (p in 1:number_of_pages) {
  
  
  # Create the URL for each page
  
  if (p == 1) {
    
    page_link <- link
    
  } else {
    
    page_link <- paste0(
      link,
      "&page=",
      p
    )
    
  }
  
  
  # Show current page
  
  print(paste("Reading page", p))
  
  
  # Navigate to the webpage
  
  b$go_to(page_link)
  
  Sys.sleep(3)
  
  
  # Retrieve rendered HTML
  
  html <- b$Runtime$evaluate(
    "document.documentElement.outerHTML"
  )$result$value
  
  
  # Check HTML
  
  if (is.null(html) || nchar(html) == 0) {
    
    print("No HTML received. Collection stopped.")
    
    break
    
  }
  
  
  page <- read_html(html)
  
  
  # Select car advertisements
  
  car_ads <- html_nodes(
    page,
    "article[data-e2e='search-result-card']"
  )
  
  
  # Check number of advertisements
  
  print(length(car_ads))
  
  
  # Stop if advertisements are unavailable
  
  if (length(car_ads) == 0) {
    
    print("No advertisements found. Check website access.")
    
    break
    
  }
  
  
  ########################################
  # 5. Retrieve embedded JSON data
  ########################################
  
  next_data <- html_nodes(
    page,
    "script#__NEXT_DATA__"
  )
  
  
  if (length(next_data) == 0) {
    
    print("No embedded JSON found.")
    
    break
    
  }
  
  
  json_text <- html_text(next_data)
  
  
  json_data <- fromJSON(
    json_text,
    simplifyVector = FALSE
  )
  
  
  # Select the car listings
  
  listing_data <- json_data$props$pageProps$
    dehydratedState$queries[[1]]$state$data$listings
  
  
  if (length(listing_data) == 0) {
    
    print("No JSON listings found.")
    
    break
    
  }
  
  
  # Extract the car IDs from JSON
  
  html_ids <- c()
  
  
  for (j in seq_along(listing_data)) {
    
    html_ids[j] <- as.character(
      listing_data[[j]]$externalId
    )
    
  }
  
  
  # Remember the current number of cars
  
  previous_number <- nrow(bilbasen_cars)
  
  
  ########################################
  # 6. Extract information for each car
  ########################################
  
  for (i in seq_along(car_ads)) {
    
    
    car <- car_ads[[i]]
    
    
    # Advertisement link
    
    car_links <- html_attr(
      html_nodes(car, "a"),
      "href"
    )
    
    
    car_links <- car_links[
      grepl("/brugt/bil/vw/", car_links)
    ]
    
    
    car_links <- car_links[
      grepl("/[0-9]+($|\\?)", car_links)
    ]
    
    
    if (length(car_links) == 0) {
      
      next
      
    }
    
    
    car_link <- car_links[1]
    
    car_link <- sub("\\?.*", "", car_link)
    
    
    # Make the link complete
    
    if (!grepl("^http", car_link)) {
      
      car_link <- paste0(
        "https://www.bilbasen.dk",
        car_link
      )
      
    }
    
    
    # Car ID from the link
    
    car_id <- sub(".*/", "", car_link)
    
    
    # Match the ID with embedded JSON
    
    position <- match(car_id, html_ids)
    
    html_car_id <- html_ids[position]
    
    
    # Make and model
    
    make_model <- html_text(
      html_element(
        car,
        "[class*='makeModel'] h3"
      ),
      trim = TRUE
    )
    
    
    # Model variant
    
    model_variant <- html_text(
      html_element(
        car,
        "[class*='makeModel'] p"
      ),
      trim = TRUE
    )
    
    
    # Alternative if the variant is missing
    
    if (is.na(model_variant) || model_variant == "") {
      
      image_text <- html_attr(
        html_nodes(car, "img"),
        "alt"
      )
      
      
      image_text <- image_text[
        grepl("^VW ", image_text)
      ]
      
      
      if (length(image_text) > 0 && !is.na(make_model)) {
        
        full_model <- image_text[1]
        
        
        if (startsWith(full_model, paste0(make_model, " "))) {
          
          model_variant <- substring(
            full_model,
            nchar(make_model) + 2
          )
          
        }
        
      }
      
    }
    
    
    # Price
    
    price <- html_text(
      html_element(
        car,
        "[class*='Listing_price']"
      ),
      trim = TRUE
    )
    
    
    # Car specifications
    
    details <- html_text(
      html_nodes(car, "li"),
      trim = TRUE
    )
    
    
    # Registration date
    
    registration <- details[
      grepl("^[0-9]{1,2}/[0-9]{4}$", details)
    ][1]
    
    
    # Mileage
    
    mileage <- details[
      grepl("^[0-9. ]+ km$", details)
    ][1]
    
    
    # Fuel type
    
    fuel <- details[
      grepl(
        "Benzin|Diesel|Plug-in|Hybrid|^El$",
        details
      )
    ][1]
    
    
    # Only keep petrol cars
    
    if (is.na(fuel) || fuel != "Benzin") {
      
      next
      
    }
    
    
    # Location
    
    location <- html_text(
      html_element(
        car,
        "[class*='Listing_location']"
      ),
      trim = TRUE
    )
    
    
    # Description
    
    description <- html_text(
      html_element(
        car,
        "[class*='Listing_description']"
      ),
      trim = TRUE
    )
    
    
    ######################################
    # 7. Dealer information
    ######################################
    
    # Seller type from embedded JSON
    
    seller_type <- NA_character_
    
    
    if (!is.na(position)) {
      
      seller <- listing_data[[position]]$sellerType
      
      
      if (!is.null(seller)) {
        
        seller_type <- seller
        
      }
      
    }
    
    
    # Dealer logo URL
    
    dealer_logo <- html_attr(
      html_element(
        car,
        "[class*='dealerLogoCard']"
      ),
      "src"
    )
    
    
    ######################################
    # 8. Combine information
    ######################################
    
    new_car <- data.frame(
      
      car_id = car_id,
      html_car_id = html_car_id,
      make_model = make_model,
      model_variant = model_variant,
      price = price,
      registration = registration,
      mileage = mileage,
      fuel = fuel,
      location = location,
      description = description,
      seller_type = seller_type,
      dealer_logo = dealer_logo,
      link = car_link,
      scrape_date = Sys.Date()
      
    )
    
    
    # Add car to the data frame
    
    bilbasen_cars <- rbind(
      bilbasen_cars,
      new_car
    )
    
  }
  
  
  ########################################
  # 9. Remove duplicates after each page
  ########################################
  
  if (nrow(bilbasen_cars) > 0) {
    
    bilbasen_cars <- bilbasen_cars[
      !duplicated(bilbasen_cars$car_id),
    ]
    
  }
  
  
  # Stop if the page contains no new cars
  
  if (nrow(bilbasen_cars) == previous_number) {
    
    print("No new petrol cars found.")
    
    break
    
  }
  
  
  # Show total number of collected cars
  
  print(
    paste(
      "Total unique cars:",
      nrow(bilbasen_cars)
    )
  )
  
  
  # Pause between pages
  
  Sys.sleep(3)
  
}


##########################################
# 10. Check that data were retrieved
##########################################

if (nrow(bilbasen_cars) == 0) {
  
  stop("No usable car advertisements collected.")
  
}


##########################################
# 11. Clean the dataset
##########################################

# Separate make and model

bilbasen_cars$make <- "VW"

bilbasen_cars$model <- sub(
  "^VW ",
  "",
  bilbasen_cars$make_model
)


# Extract engine displacement

bilbasen_cars$displacement <- str_extract(
  bilbasen_cars$model_variant,
  "^[0-9]+[,.][0-9]+"
)


bilbasen_cars$displacement <- as.numeric(
  sub(",", ".", bilbasen_cars$displacement)
)


# Convert price to numeric

bilbasen_cars$price_numeric <- as.numeric(
  gsub("[^0-9]", "", bilbasen_cars$price)
)


# Convert mileage to numeric

bilbasen_cars$mileage_numeric <- as.numeric(
  gsub("[^0-9]", "", bilbasen_cars$mileage)
)


# Extract registration year

bilbasen_cars$year <- as.numeric(
  sub(".*/", "", bilbasen_cars$registration)
)


# Separate city and region

bilbasen_cars$city <- sub(
  ",.*",
  "",
  bilbasen_cars$location
)


bilbasen_cars$region <- sub(
  "^[^,]+, *",
  "",
  bilbasen_cars$location
)


##########################################
# 12. Verify car IDs
##########################################

id_comparison <- bilbasen_cars[, c(
  "car_id",
  "html_car_id"
)]


# Check whether the IDs match

id_comparison$match <- (
  id_comparison$car_id ==
    id_comparison$html_car_id
)


head(id_comparison, 10)

table(id_comparison$match, useNA = "ifany")


# Check that all IDs match

all(id_comparison$match)


##########################################
# 13. Create the final dataset
##########################################

bilbasen_final <- bilbasen_cars[, c(
  
  "car_id",
  "html_car_id",
  "make",
  "model",
  "model_variant",
  "displacement",
  "price_numeric",
  "registration",
  "year",
  "mileage_numeric",
  "fuel",
  "description",
  "seller_type",
  "dealer_logo",
  "city",
  "region",
  "link",
  "scrape_date"
  
)]


# Rename numeric columns

names(bilbasen_final)[
  names(bilbasen_final) == "price_numeric"
] <- "price"


names(bilbasen_final)[
  names(bilbasen_final) == "mileage_numeric"
] <- "mileage"


# Reset row numbers

rownames(bilbasen_final) <- NULL


##########################################
# 14. Check the final dataset
##########################################

# Number of cars

nrow(bilbasen_final)


# Number of variables

ncol(bilbasen_final)


# Structure of the dataset

str(bilbasen_final)


# Check missing values

colSums(is.na(bilbasen_final))


# Check duplicate IDs

sum(duplicated(bilbasen_final$car_id))


# Check fuel types

table(bilbasen_final$fuel)


# Check seller types

table(bilbasen_final$seller_type)


# Check car models

table(bilbasen_final$model)


##########################################
# 15. Overview for the report
##########################################

report_table <- bilbasen_final[, c(
  
  "car_id",
  "make",
  "model",
  "model_variant",
  "displacement",
  "price",
  "year",
  "mileage",
  "fuel",
  "seller_type",
  "city",
  "region"
  
)]


head(report_table, 10)

View(report_table)

View(bilbasen_final)


##########################################
# 16. Save results
##########################################

write.csv(
  bilbasen_final,
  "OLA4_1_1_Bilbasen.csv",
  row.names = FALSE
)


##########################################
# 17. Final checks
##########################################

cat(
  "Number of unique cars:",
  nrow(bilbasen_final),
  "\n"
)


cat(
  "Number of variables:",
  ncol(bilbasen_final),
  "\n"
)


cat(
  "Duplicate car IDs:",
  sum(duplicated(bilbasen_final$car_id)),
  "\n"
)


cat(
  "All HTML IDs match:",
  all(id_comparison$match),
  "\n"
)


cat(
  "Collection date:",
  as.character(Sys.Date()),
  "\n"
)


##########################################
# 18. Close Chrome session
##########################################

b$close()


##########################################
# Exercise 1.1 finished
##########################################

write.csv(
  bilbasen_final,
  "OLA4_1_1_Bilbasen_test.csv",
  row.names = FALSE
)




##########################################
# OLA 4 - Exercise 1.2
# Retrieve VW petrol cars from Germany
##########################################

library(rvest)
library(stringr)


##########################################
# 1. Retrieve website
##########################################

link <- "https://www.autoscout24.de/lst/volkswagen/ft_benzin"

# Use with approved automated access
page <- read_html(link)

html_text(html_nodes(page, "title"))

car_ads <- html_nodes(page, "article")

length(car_ads)

# SCREENSHOT 1 - Website title and number of cars


##########################################
# 2. Investigate HTML structure
##########################################

first_car <- car_ads[[1]]

first_car

html_attrs(first_car)

# SCREENSHOT 2 - HTML attributes


##########################################
# 3. Extract car information
##########################################

german_cars <- data.frame(
  
  car_id = html_attr(car_ads, "data-guid"),
  
  make = html_attr(car_ads, "data-make"),
  
  model = html_attr(car_ads, "data-model"),
  
  price_eur = as.numeric(
    html_attr(car_ads, "data-price")
  ),
  
  mileage = as.numeric(
    html_attr(car_ads, "data-mileage")
  ),
  
  registration = html_attr(
    car_ads, "data-first-registration"
  ),
  
  fuel = html_attr(car_ads, "data-fuel-type"),
  
  seller_type = html_attr(
    car_ads, "data-seller-type"
  ),
  
  dealer_id = html_attr(
    car_ads, "data-customer-id"
  ),
  
  postal_code = html_attr(
    car_ads, "data-listing-zip-code"
  ),
  
  country_code = html_attr(
    car_ads, "data-listing-country"
  ),
  
  link = NA_character_,
  
  scrape_date = Sys.Date()
  
)


##########################################
# 4. Clean the dataset
##########################################

# Extract registration year

german_cars$year <- as.numeric(
  sub(".*-", "", german_cars$registration)
)


# Select VW petrol cars in Germany

german_cars <- german_cars[
  which(
    german_cars$make == "volkswagen" &
      german_cars$fuel == "b" &
      german_cars$country_code == "d"
  ),
]


# Standardize manufacturer and fuel

german_cars$make <- "VW"

german_cars$fuel <- "Benzin"

german_cars$country <- "Germany"


# Remove duplicate advertisements

german_cars <- german_cars[
  !duplicated(german_cars$car_id),
]


##########################################
# 5. Extract advertisement links
##########################################

for (i in seq_along(car_ads)) {
  
  car <- car_ads[[i]]
  
  car_id <- html_attr(car, "data-guid")
  
  links <- html_attr(
    html_nodes(car, "a"),
    "href"
  )
  
  links <- links[
    !is.na(links) &
      grepl(car_id, links, fixed = TRUE)
  ]
  
  position <- match(
    car_id,
    german_cars$car_id
  )
  
  if (is.na(position)) {
    next
  }
  
  if (length(links) > 0) {
    
    car_link <- links[1]
    
    if (startsWith(car_link, "/")) {
      
      car_link <- paste0(
        "https://www.autoscout24.de",
        car_link
      )
      
    }
    
    german_cars$link[position] <- car_link
    
  }
  
}

head(german_cars$link)


##########################################
# 6. Create report table
##########################################

german_report <- german_cars[, c(
  
  "car_id",
  "make",
  "model",
  "price_eur",
  "mileage",
  "year",
  "fuel",
  "postal_code",
  "country"
  
)]

head(german_report, 10)

View(german_report)

# SCREENSHOT 3 - Generated car table


##########################################
# 7. Check the dataset
##########################################

nrow(german_cars)

ncol(german_cars)

colSums(is.na(german_cars))

sum(duplicated(german_cars$car_id))

table(german_cars$fuel)

table(german_cars$model)

# SCREENSHOT 4 - Data quality checks


##########################################
# 8. Save dataset
##########################################

write.csv(
  german_cars,
  "OLA4_1_2_AutoScout24.csv",
  row.names = FALSE
)


##########################################
# 9. Final results
##########################################

cat(
  "Number of unique cars:",
  nrow(german_cars),
  "\n"
)

cat(
  "Number of variables:",
  ncol(german_cars),
  "\n"
)

cat(
  "Duplicate car IDs:",
  sum(duplicated(german_cars$car_id)),
  "\n"
)

cat(
  "Missing advertisement links:",
  sum(is.na(german_cars$link)),
  "\n"
)

cat(
  "Collection date:",
  as.character(Sys.Date()),
  "\n"
)

# SCREENSHOT 5 - Final results


##########################################
# End of Exercise 1.2
##########################################

