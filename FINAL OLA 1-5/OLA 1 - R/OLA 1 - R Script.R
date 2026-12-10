##Assignment 1.1 - Find data
##The data on properties for sale in Assignment 1 was obtained by web scraping boligsiden.dk.
##There is a CSV file in the folder containing the OLA assignment. Below are two images from
##boligsiden.dk. Find the two rows in the CSV file that match the two houses.

dfhouses <- read.csv(
  "https://gist.githubusercontent.com/ayki1000/03cdebe8d2d50a16ef6c2fcd4802c6fd/raw/a2f8319a3277cfb822af5eb0962b8e486818866d/boligsiden.csv",
  sep = ",",
  header = TRUE
  ) 
#Uploaded the csv to github for easier access of reader to access the df

summary(dfhouses)
#to see a summary of all columns, this was done to easily see 
#what columns I should go after for the image matching since we cant now 
#the parameters that was scraped meaning the column names from the df

names(dfhouses) <- c(
  "price",
  "street",
  "street_number",
  "postal_code",
  "city",
  "price_per_sqm",
  "size_sqm",
  "monthly_cost",
  "lot_size_sqm",
  "rooms",
  "days_on_market",
  "year_built"
) 
#renaming the columns for consitency reasons 
#since I am answering an english verison

house1 <- subset(dfhouses,street=="tousvej" & street_number=="106")
house2 <- subset(dfhouses,street=="egevej" & street_number=="20")



##1.2
#Række 1 - https://www.boligsiden.dk/adresse/jeppe-aakjaers-vej-20-8620-kjellerup
#Række 2 - https://www.boligsiden.dk/adresse/ringridervej-40-6400-soenderborg

##1.3


