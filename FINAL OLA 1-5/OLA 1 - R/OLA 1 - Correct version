##Opgave 1.1 - Find data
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


#Opgave 2.1

newhomesny <- newhomes %>% filter(complete.cases(.))
newhomesny$pris <- as.numeric(gsub("[^0-9]", "", newhomesny$pris))
newhomesny$størrelse <- as.numeric(gsub("[^0-9]", "", newhomesny$størrelse))
newhomesny$kvmpris <- as.numeric(gsub("[^0-9]", "", newhomesny$kvmpris))
newhomesny$mdudg <- as.numeric(gsub("[^0-9]", "", newhomesny$mdudg))
newhomesny$grund <- as.numeric(gsub("[^0-9]", "", newhomesny$grund))
newhomesny$liggetid <- as.numeric(gsub("[^0-9]", "", newhomesny$liggetid))

newhomesny$vej <- as.factor(newhomesny$vej)
newhomesny$vejnr <- as.factor(newhomesny$vejnr)
newhomesny$postnr <- as.factor(newhomesny$postnr)
newhomesny$by <- as.factor(newhomesny$by)

View(newhomesny)

summary(newhomesny)
View(newhomesny)

#Opgave 2.2

cor(newhomesny$pris, newhomesny$størrelse)

#Opgave 2.3 

newhomesny$alder <- 2026 - newhomesny$opført

model1 <- lm(kvmpris ~ liggetid, data = newhomesny)
model2 <- lm(kvmpris ~ størrelse, data = newhomesny)
model3 <- lm(kvmpris ~ grund, data = newhomesny)
model4 <- lm(kvmpris ~ værelser, data = newhomesny)
model5 <- lm(kvmpris ~ alder, data = newhomesny)



kor_data <- newhomesny[, c("liggetid",
                           "pris",
                           "størrelse",
                           "grund",
                           "alder",
                           "værelser")]
cor(kor_data)

#Opgave 3



#Opgave 3.1


#Funtkion som kaster 25.000 terninger og beregner andelen som bliver fem.

Femere <- function() {
  Terninger25000 <- sample(1:6, 25000, replace = TRUE)
  Andel <- sum(Terninger25000==5) / 25000
  Andel
}

#Opgave 3.2

#Definer en funktion som kaster med seks terninger.

SeksTerninger <- function () {
  die <- 1:6
  dice <- sample(die, size = 6, replace = TRUE)
  sum(dice)
}

#Definer en funktion som kaster de 6 terninger 10000 gange, og giver et output i barplot

sekstusind <- replicate(10000, SeksTerninger())

BarPlot1 <- function() {
  qplot(sekstusind, geom = "histogram", 
        binwidth = 1,
        main = "Sum af seks terninger", 
        xlab = "Sum", 
        ylab = "Antal")
}

#Opgave 3.3

#Kopi af 3.2, dog med 1 mio, replikationer

BarPlot2 <- function() {
  sekstusind <- replicate(1000000, SeksTerninger())
  qplot(sekstusind, geom = "histogram", 
        binwidth = 1,
        main = "Sum af seks terninger", 
        xlab = "Sum", 
        ylab = "Antal")
}

#Opgave 3.4 
FastRække <- 2:6
TilfældigRække <- sample(c(1, 2, 3, 5, 6))
matrix_data <- cbind(FastRække, TilfældigRække)


Matrix1 <- function() {
  FastRække <- 2:6
  TilfældigRække <- sample(c(1, 2, 3, 5, 6))
  matrix_data <- cbind(FastRække, TilfældigRække)
  matrix_data
}

#Overstående er opdelt, understående er en funktion så man får et nyt hver gang.


#Opgave 4

#Opgave 4.1

Data <- data.frame(
  Klasse = rep(c("A","B","C","D"), each = 9),
  Tal = rep(seq(1, 9), times = 4),
  Obs = rep(seq(9, 81, by = 9), times = 4)
)
View(Data)

#Opgave 4.2

DataNy1 <- data.frame()

for (i in 1:nrow(Data)) {
  if (i %% 3 == 0) {
    DataNy1 <- rbind(DataNy1, data.frame(
      Klasse = Data$Klasse[i], 
      Tal = Data$Tal[i], 
      Obs = mean(Data$Obs[(i-2):i])
    ))
  }
}

View(DataNy1)

#Opgave 4.3

library("tidyr")

names(DataNy1)[2] <- "Uge"

DataNy4 <- pivot_wider(
  DataNy1,
  names_from = Klasse,
  values_from = Obs
)
