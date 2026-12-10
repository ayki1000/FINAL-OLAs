##########################################
# Exercise 5.1 - Quarterly year-on-year real growth
##########################################
library(eurostat)
library(dplyr)
library(ggplot2)

countries <- c(
  "DK", "BE", "NL", "SE", "AT",
  "DE", "FR", "IT", "ES"
)
# Country codes for the nine countries in the exercise


euro_data <- get_eurostat(
  "namq_10_fcs",
  time_format = "num"
)
# Retrieve quarterly household consumption data from Eurostat


euro_data <- euro_data |>
  filter(
    geo %in% countries,
    freq == "Q",
    na_item == "P31_S14",
    unit == "CLV_PCH_SM",
    s_adj == "SCA",
    TIME_PERIOD >= 2000,
    TIME_PERIOD <= 2023.25
  )
# Keep quarterly seasonally adjusted household consumption
# measured as year-on-year real percentage growth
# from 2000Q1 through 2023Q2

euro_data <- euro_data |>
  mutate(
    country = case_when(
      geo == "DK" ~ "Denmark",
      geo == "BE" ~ "Belgium",
      geo == "NL" ~ "Netherlands",
      geo == "SE" ~ "Sweden",
      geo == "AT" ~ "Austria",
      geo == "DE" ~ "Germany",
      geo == "FR" ~ "France",
      geo == "IT" ~ "Italy",
      geo == "ES" ~ "Spain"
    )
  )

# Replace country codes with country names


euro_data <- euro_data |>
  mutate(
    year = floor(TIME_PERIOD),
    quarter_number = round((TIME_PERIOD - year) * 4) + 1,
    quarter = paste0(year, "Q", quarter_number)
  )

# Convert Eurostat's numeric time variable into quarter names


exercise_5_1 <- euro_data |>
  select(
    country,
    quarter,
    real_growth = values
  )

# Keep only the variables needed for the exercise


View(exercise_5_1)
# View the final dataset

unique(exercise_5_1$country)
# Check that all nine countries are included

unique(exercise_5_1$quarter)[1]
# Check the first quarter

tail(unique(exercise_5_1$quarter), 1)
# Check the final quarter

table(exercise_5_1$country)
# Check the number of observations for each country

quarters <- unique(exercise_5_1$quarter)
# Store the quarters in their current order

exercise_5_1$quarter <- factor(
  exercise_5_1$quarter,
  levels = quarters
)
# Keep the quarters in chronological order

x_labels <- quarters[
  seq(1, length(quarters), by = 8)
]
# Show approximately one label every two years


ggplot(
  exercise_5_1,
  aes(
    x = quarter,
    y = real_growth,
    group = country,
    color = country
  )
) +
  geom_hline(
    yintercept = 0,
    linetype = "dashed"
  ) +
  geom_line() +
  scale_x_discrete(
    breaks = x_labels
  ) +
  labs(
    title = "Quarterly Year-on-Year Real Growth in Household Consumption",
    subtitle = "2000Q1 - 2023Q2",
    x = "Quarter",
    y = "Annual Real Growth (%)",
    color = "Country",
    caption = "Source: Eurostat, namq_10_fcs"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )


##########################################
# Exercise 5.2 - Highest average real growth
##########################################

average_growth_5_2 <- exercise_5_1 |>
  group_by(country) |>
  summarise(
    average_growth = mean(real_growth, na.rm = TRUE)
  )
# Calculate the average quarterly year-on-year real growth for each country


average_growth_5_2 <- average_growth_5_2 |>
  arrange(desc(average_growth))
# Sort the countries from highest to lowest average growth


average_growth_5_2$average_growth <-
  round(average_growth_5_2$average_growth, 2)
# Round the averages to two decimals


average_growth_5_2 <- average_growth_5_2 |>
  mutate(
    growth_level = case_when(
      average_growth < 0.5 ~ "Below 0.5%",
      average_growth >= 0.5 & average_growth < 1 ~ "0.5% - 0.99%",
      average_growth >= 1 & average_growth <= 1.5 ~ "1% - 1.5%",
      average_growth > 1.5 ~ "Above 1.5%"
    )
  )
# Create categories based on the strength of average growth


average_growth_5_2
# Show the full table


average_growth_5_2[1, ]
# Show the country with the highest average growth


ggplot(
  average_growth_5_2,
  aes(
    x = reorder(country, average_growth),
    y = average_growth,
    fill = growth_level
  )
) +
  geom_col() +
  geom_text(
    aes(label = average_growth),
    hjust = -0.1
  ) +
  coord_flip() +
  scale_fill_manual(
    values = c(
      "Below 0.5%" = "red3",
      "0.5% - 0.99%" = "lightcoral",
      "1% - 1.5%" = "lightgreen",
      "Above 1.5%" = "darkgreen"
    )
  ) +
  labs(
    title = "Average Quarterly Year-on-Year Real Growth",
    x = "Country",
    y = "Average Real Growth (%)",
    fill = "Growth level",
    caption = "Source: Eurostat, namq_10_fcs"
  ) +
  ylim(
    0,
    max(average_growth_5_2$average_growth) + 0.3
  ) +
  theme_minimal()


##########################################
# Exercise 5.3 - Coronavirus crisis as an outlier
##########################################

corona_period <- c(
  "2020Q1", "2020Q2", "2020Q3", "2020Q4",
  "2021Q1", "2021Q2", "2021Q3", "2021Q4"
)
# ok Define the coronavirus period as 2020Q1 through 2021Q4


without_corona <- exercise_5_1 |>
  filter(!quarter %in% corona_period)
# Remove the coronavirus period from the dataset


with_corona <- exercise_5_1 |>
  group_by(country) |>
  summarise(
    with_corona = mean(real_growth, na.rm = TRUE)
  )
# Calculate average growth using the full period


without_corona_average <- without_corona |>
  group_by(country) |>
  summarise(
    without_corona = mean(real_growth, na.rm = TRUE)
  )
# Calculate average growth after removing the coronavirus period


corona_effect <- merge(
  with_corona,
  without_corona_average,
  by = "country"
)
# Combine the two averages for each country


corona_effect$difference <-
  corona_effect$without_corona -
  corona_effect$with_corona
# Calculate how much the average changes when COVID is removed


corona_effect$absolute_difference <-
  abs(corona_effect$difference)
# Calculate the absolute change so positive and negative effects can be compared


corona_effect <- corona_effect |>
  arrange(desc(absolute_difference))
# Sort countries from largest to smallest COVID effect


corona_effect$with_corona <-
  round(corona_effect$with_corona, 2)
# Round the full-period average

corona_effect$without_corona <-
  round(corona_effect$without_corona, 2)
# Round the average without COVID

corona_effect$difference <-
  round(corona_effect$difference, 2)
# Round the difference

corona_effect$absolute_difference <-
  round(corona_effect$absolute_difference, 2)
# Round the absolute difference


corona_effect
# Show the results for all countries


corona_effect[1, ]
# Show the country where COVID had the greatest effect

ggplot(
  corona_effect,
  aes(
    x = reorder(country, absolute_difference),
    y = difference
  )
) +
  geom_col() +
  geom_text(
    aes(label = difference),
    hjust = -0.1
  ) +
  coord_flip() +
  labs(
    title = "Effect of the Coronavirus Crisis on Average Real Growth",
    subtitle = "Difference between average growth with and without 2020Q1-2021Q4",
    x = "Country",
    y = "Difference in Percentage Points",
    caption = "Source: Eurostat, namq_10_fcs"
  ) +
  theme_minimal()




##########################################
# Exercise 5.4 - Effect of COVID-19 on consumption
##########################################

library(eurostat)
library(dplyr)
library(ggplot2)
library(restatapi)
# Load the packages needed for Eurostat data, data handling and plotting


##########################################
# Get European country codes
##########################################

meta_5_4 <- get_eurostat_dsd("namq_10_fcs")
# Retrieve metadata for the Eurostat dataset


geo_meta <- meta_5_4 |>
  filter(concept == "geo")
# Keep the metadata containing countries/geographical areas


europe_codes <- geo_meta |>
  filter(
    !code %in% c(
      "EU27_2020", "EA", "EA21",
      "EA20", "EA19", "EA12"
    )
  ) |>
  pull(code)
# Create a list of country codes and remove EU/euro-area totals


europe_codes
# View the country codes


##########################################
# Retrieve the data
##########################################

data_5_4 <- get_eurostat(
  "namq_10_fcs",
  time_format = "num"
)
# Retrieve household consumption data from Eurostat


data_5_4 <- data_5_4 |>
  filter(
    geo %in% europe_codes,
    freq == "Q",
    na_item == "P31_S14",
    unit == "CLV_PCH_SM",
    s_adj == "SCA",
    TIME_PERIOD >= 2020,
    TIME_PERIOD <= 2023.25
  )
# Keep year-on-year real household consumption growth
# from 2020Q1 through 2023Q2


View(data_5_4)
# View the filtered data


##########################################
# Check the data
##########################################

unique(data_5_4$geo)
# Show countries included


table(data_5_4$geo)
# Show number of observations for each country


sum(is.na(data_5_4$values))
# Check for missing values


min(data_5_4$TIME_PERIOD)
# Check starting period


max(data_5_4$TIME_PERIOD)
# Check ending period


##########################################
# Calculate average growth by country
##########################################

average_growth_5_4 <- data_5_4 |>
  group_by(geo) |>
  summarise(
    average_growth = mean(values, na.rm = TRUE)
  )
# Calculate average quarterly year-on-year real growth for each country


country_names <- geo_meta |>
  select(code, name)
# Create a table containing country codes and country names


average_growth_5_4 <- average_growth_5_4 |>
  left_join(
    country_names,
    by = c("geo" = "code")
  )
# Add the country names


average_growth_5_4 <- average_growth_5_4 |>
  arrange(average_growth)
# Sort from lowest to highest average growth


average_growth_5_4$average_growth <-
  round(average_growth_5_4$average_growth, 2)
# Round the averages to two decimals


##########################################
# Create growth categories for colors
##########################################

average_growth_5_4 <- average_growth_5_4 |>
  mutate(
    growth_level = case_when(
      average_growth < 0 ~ "Below 0%",
      average_growth >= 0 & average_growth < 0.25 ~ "0% - 0.24%",
      average_growth >= 0.25 & average_growth < 0.5 ~ "0.25% - 0.49%",
      average_growth >= 0.5 & average_growth <= 1 ~ "0.5% - 1%",
      average_growth > 1 ~ "Above 1%"
    )
  )
# Create categories based on how strong the average growth is


average_growth_5_4$growth_level <- factor(
  average_growth_5_4$growth_level,
  levels = c(
    "Below 0%",
    "0% - 0.24%",
    "0.25% - 0.49%",
    "0.5% - 1%",
    "Above 1%"
  )
)
# Keep the growth categories in a logical order


average_growth_5_4
# Show all countries and their growth categories


average_growth_5_4[1, ]
# Show the country with the lowest average growth


##########################################
# Plot the 10 lowest countries
##########################################

lowest_10 <- average_growth_5_4 |>
  slice(1:10)
# Select the 10 countries with the lowest average growth


ggplot(
  lowest_10,
  aes(
    x = reorder(name, average_growth),
    y = average_growth,
    fill = growth_level
  )
) +
  geom_col() +
  geom_hline(
    yintercept = 0,
    linetype = "dashed"
  ) +
  geom_text(
    aes(label = average_growth),
    hjust = -0.1
  ) +
  coord_flip() +
  scale_fill_manual(
    values = c(
      "Below 0%" = "red3",
      "0% - 0.24%" = "lightblue",
      "0.25% - 0.49%" = "lightskyblue",
      "0.5% - 1%" = "dodgerblue3",
      "Above 1%" = "blue4"
    )
  ) +
  labs(
    title = "Lowest Average Real Growth in Household Consumption",
    subtitle = "2020Q1 - 2023Q2",
    x = "Country",
    y = "Average Year-on-Year Real Growth (%)",
    fill = "Growth level",
    caption = "Source: Eurostat, namq_10_fcs"
  ) +
  theme_minimal()
