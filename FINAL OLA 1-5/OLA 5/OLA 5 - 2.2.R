library(chromote)
library(rvest)

searches <- c(
  "VW Polo petrol" =
    "https://www.bilbasen.dk/brugt/bil/vw/polo?fuel=1&includeengroscvr=true&includeleasing=false",
  "VW T-Roc petrol" =
    "https://www.bilbasen.dk/brugt/bil/vw/t-roc?fuel=1&includeengroscvr=true&includeleasing=false"
)

results <- list()
browser <- ChromoteSession$new()

tryCatch({
  for (search_name in names(searches)) {
    browser$go_to(searches[[search_name]])
    Sys.sleep(3)
    
    html <- browser$Runtime$evaluate(
      "document.documentElement.outerHTML"
    )$result$value
    
    page <- read_html(html)
    ads <- html_elements(
      page,
      "article[data-e2e='search-result-card']"
    )
    
    if (length(ads) == 0) {
      stop(paste("No listings found for", search_name))
    }
    
    cars <- data.frame(
      search_name = character(),
      model = character(),
      car_id = character(),
      price = character(),
      link = character(),
      collected_at = character()
    )
    
    for (ad in ads) {
      links <- html_attr(html_elements(ad, "a"), "href")
      links <- links[!is.na(links)]
      links <- sub("\\?.*", "", links)
      links <- links[grepl("/brugt/bil/vw/.*/[0-9]+$", links)]
      
      if (length(links) == 0) {
        stop(paste("A car link is missing from", search_name))
      }
      
      link <- links[1]
      
      if (!startsWith(link, "http")) {
        link <- paste0("https://www.bilbasen.dk", link)
      }
      
      model <- html_text2(
        html_element(ad, "[class*='makeModel'] h3")
      )
      
      price <- html_text2(
        html_element(ad, "[class*='Listing_price']")
      )
      
      car_id <- sub(".*/", "", link)
      
      if (is.na(model) || model == "" ||
          is.na(price) || price == "") {
        stop(paste("A model or price is missing from", search_name))
      }
      
      cars <- rbind(cars, data.frame(
        search_name = search_name,
        model = model,
        car_id = car_id,
        price = price,
        link = link,
        collected_at = format(
          Sys.time(), "%Y-%m-%d %H:%M:%S %z"
        )
      ))
    }
    
    if (anyDuplicated(cars$car_id)) {
      stop(paste("Duplicate car IDs found in", search_name))
    }
    
    results[[search_name]] <- cars
    cat(search_name, ":", nrow(cars), "cars collected\n")
  }
}, finally = {
  browser$close()
})

all_cars <- do.call(rbind, results)
rownames(all_cars) <- NULL

output_file <- paste0(
  "OLA5_Bilbasen_",
  format(Sys.time(), "%Y-%m-%d_%H-%M-%S"),
  ".csv"
)

write.csv(
  all_cars,
  file = output_file,
  row.names = FALSE,
  na = ""
)

cat("Total cars:", nrow(all_cars), "\n")
cat("CSV saved at:", normalizePath(output_file), "\n")