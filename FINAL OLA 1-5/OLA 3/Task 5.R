
##########################################
# OLA 3 - Exercise 5.2
# Wind observations from DMI
# November 2022 and October 2023
##########################################

# Install these packages only if needed:
# install.packages("httr")
# install.packages("jsonlite")
# install.packages("ggplot2")

library(httr)
library(jsonlite)
library(ggplot2)


##########################################
# 1. Define the DMI API address
##########################################

baseurl <- paste0(
  "https://opendataapi.dmi.dk/v2/metObs/",
  "collections/observation/items"
)


# Stations:
# Aarhus Syd = 06074
# Anholt = 06079

aarhus_id <- "06074"
anholt_id <- "06079"


# Wind parameters:
# Hourly mean wind speed in m/s
# Hourly mean wind direction in degrees

wind_speed <- "wind_speed_past1h"
wind_direction <- "wind_dir_past1h"


##########################################
# 2. Function to download data from DMI
##########################################

# Same basic method as our classmates.
# GET downloads data from the API.
# fromJSON converts the response into R data.

get_wind <- function(station, parameter,
                     firstdate, lastdate) {
  
  response <- GET(
    baseurl,
    query = list(
      stationId = station,
      parameterId = parameter,
      datetime = paste0(
        firstdate, "/", lastdate
      ),
      limit = 10000
    )
  )
  
  
  # Check whether the request worked
  
  stop_for_status(response)
  
  
  # Convert downloaded JSON into R data
  
  data <- fromJSON(
    content(
      response,
      as = "text",
      encoding = "UTF-8"
    )
  )
  
  
  # Extract observation times and values
  
  wind <- data$features$properties[
    , c("observed", "value")
  ]
  
  
  # Convert observation times
  
  wind$observed <- as.POSIXct(
    wind$observed,
    format = "%Y-%m-%dT%H:%M:%S",
    tz = "UTC"
  )
  
  
  # Arrange by date and time
  
  wind <- wind[
    order(wind$observed),
  ]
  
  
  return(wind)
}


##########################################
# 3. NOVEMBER 2022
# Select dates
##########################################

# Same period as our classmates:
# 14 November to 21 November 2022

first_2022 <- "2022-11-14T00:00:00Z"
last_2022 <- "2022-11-21T00:00:00Z"


##########################################
# 4. Download Aarhus Syd observations
##########################################

# Wind speed

aarhus_speed_2022 <- get_wind(
  aarhus_id,
  wind_speed,
  first_2022,
  last_2022
)


# Wind direction

aarhus_direction_2022 <- get_wind(
  aarhus_id,
  wind_direction,
  first_2022,
  last_2022
)


# Rename measurement columns

names(aarhus_speed_2022)[2] <- "speed"

names(aarhus_direction_2022)[2] <- "direction"


# Combine speed and direction by time

aarhus_2022 <- merge(
  aarhus_speed_2022,
  aarhus_direction_2022,
  by = "observed",
  all = TRUE
)


# Add station name

aarhus_2022$Station <- "Aarhus Syd"


##########################################
# 5. Download Anholt observations
##########################################

# Wind speed

anholt_speed_2022 <- get_wind(
  anholt_id,
  wind_speed,
  first_2022,
  last_2022
)


# Wind direction

anholt_direction_2022 <- get_wind(
  anholt_id,
  wind_direction,
  first_2022,
  last_2022
)


# Rename columns

names(anholt_speed_2022)[2] <- "speed"

names(anholt_direction_2022)[2] <- "direction"


# Combine speed and direction

anholt_2022 <- merge(
  anholt_speed_2022,
  anholt_direction_2022,
  by = "observed",
  all = TRUE
)


anholt_2022$Station <- "Anholt"


##########################################
# 6. Combine the two stations
##########################################

wind_2022 <- rbind(
  aarhus_2022,
  anholt_2022
)


# Arrange observations by time

wind_2022 <- wind_2022[
  order(wind_2022$observed),
]


# Check observations

head(wind_2022)

table(wind_2022$Station)

View(wind_2022)


##########################################
# 7. Maximum wind speed in November 2022
##########################################

max_2022 <- aggregate(
  speed ~ Station,
  data = wind_2022,
  FUN = max,
  na.rm = TRUE
)


print(max_2022)


##########################################
# 8. November 2022 wind speed graph
##########################################

plot_2022_speed <- ggplot(
  wind_2022,
  aes(
    x = observed,
    y = speed,
    color = Station
  )
) +
  
  geom_line(
    linewidth = 0.8,
    na.rm = TRUE
  ) +
  
  scale_color_manual(
    values = c(
      "Aarhus Syd" = "steelblue",
      "Anholt" = "darkorange"
    )
  ) +
  
  scale_x_datetime(
    date_breaks = "1 day",
    date_labels = "%d/%m",
    timezone = "UTC"
  ) +
  
  labs(
    title = "Wind Speed at Aarhus Syd and Anholt",
    subtitle = "14-21 November 2022 (UTC)",
    x = "Date (UTC)",
    y = "Hourly mean wind speed (m/s)",
    color = "Station",
    caption = "Source: DMI metObs, wind_speed_past1h"
  ) +
  
  theme_minimal()


print(plot_2022_speed)


##########################################
# 9. November 2022 wind direction graph
##########################################

# The direction tells us where
# the wind comes from.
#
# 0 or 360 = North
# 90 = East
# 180 = South
# 270 = West


plot_2022_direction <- ggplot(
  wind_2022,
  aes(
    x = observed,
    y = direction,
    color = Station
  )
) +
  
  geom_point(
    size = 1.5,
    na.rm = TRUE
  ) +
  
  facet_wrap(
    ~ Station,
    ncol = 1
  ) +
  
  scale_color_manual(
    values = c(
      "Aarhus Syd" = "steelblue",
      "Anholt" = "darkorange"
    )
  ) +
  
  scale_x_datetime(
    date_breaks = "1 day",
    date_labels = "%d/%m",
    timezone = "UTC"
  ) +
  
  scale_y_continuous(
    limits = c(0, 360),
    breaks = c(0, 90, 180, 270, 360),
    labels = c("N", "E", "S", "W", "N")
  ) +
  
  labs(
    title = "Wind Direction at Aarhus Syd and Anholt",
    subtitle = "14-21 November 2022 (UTC)",
    x = "Date (UTC)",
    y = "Direction the wind comes from",
    caption = "Source: DMI metObs, wind_dir_past1h"
  ) +
  
  theme_minimal()


print(plot_2022_direction)


##########################################
# 10. OCTOBER 2023
# Select dates
##########################################

# Same period as our classmates:
# 18 October to 23 October 2023

first_2023 <- "2023-10-18T00:00:00Z"
last_2023 <- "2023-10-23T00:00:00Z"


##########################################
# 11. Download Aarhus Syd observations
##########################################

aarhus_speed_2023 <- get_wind(
  aarhus_id,
  wind_speed,
  first_2023,
  last_2023
)


aarhus_direction_2023 <- get_wind(
  aarhus_id,
  wind_direction,
  first_2023,
  last_2023
)


names(aarhus_speed_2023)[2] <- "speed"

names(aarhus_direction_2023)[2] <- "direction"


aarhus_2023 <- merge(
  aarhus_speed_2023,
  aarhus_direction_2023,
  by = "observed",
  all = TRUE
)


aarhus_2023$Station <- "Aarhus Syd"


##########################################
# 12. Download Anholt observations
##########################################

anholt_speed_2023 <- get_wind(
  anholt_id,
  wind_speed,
  first_2023,
  last_2023
)


anholt_direction_2023 <- get_wind(
  anholt_id,
  wind_direction,
  first_2023,
  last_2023
)


names(anholt_speed_2023)[2] <- "speed"

names(anholt_direction_2023)[2] <- "direction"


anholt_2023 <- merge(
  anholt_speed_2023,
  anholt_direction_2023,
  by = "observed",
  all = TRUE
)


anholt_2023$Station <- "Anholt"


##########################################
# 13. Combine the two stations
##########################################

wind_2023 <- rbind(
  aarhus_2023,
  anholt_2023
)


wind_2023 <- wind_2023[
  order(wind_2023$observed),
]


head(wind_2023)

table(wind_2023$Station)

View(wind_2023)


##########################################
# 14. Maximum wind speed in October 2023
##########################################

max_2023 <- aggregate(
  speed ~ Station,
  data = wind_2023,
  FUN = max,
  na.rm = TRUE
)


print(max_2023)


##########################################
# 15. October 2023 wind speed graph
##########################################

plot_2023_speed <- ggplot(
  wind_2023,
  aes(
    x = observed,
    y = speed,
    color = Station
  )
) +
  
  geom_line(
    linewidth = 0.8,
    na.rm = TRUE
  ) +
  
  scale_color_manual(
    values = c(
      "Aarhus Syd" = "steelblue",
      "Anholt" = "darkorange"
    )
  ) +
  
  scale_x_datetime(
    date_breaks = "1 day",
    date_labels = "%d/%m",
    timezone = "UTC"
  ) +
  
  labs(
    title = "Wind Speed at Aarhus Syd and Anholt",
    subtitle = "18-23 October 2023 (UTC)",
    x = "Date (UTC)",
    y = "Hourly mean wind speed (m/s)",
    color = "Station",
    caption = "Source: DMI metObs, wind_speed_past1h"
  ) +
  
  theme_minimal()


print(plot_2023_speed)


##########################################
# 16. October 2023 wind direction graph
##########################################

plot_2023_direction <- ggplot(
  wind_2023,
  aes(
    x = observed,
    y = direction,
    color = Station
  )
) +
  
  geom_point(
    size = 1.5,
    na.rm = TRUE
  ) +
  
  facet_wrap(
    ~ Station,
    ncol = 1
  ) +
  
  scale_color_manual(
    values = c(
      "Aarhus Syd" = "steelblue",
      "Anholt" = "darkorange"
    )
  ) +
  
  scale_x_datetime(
    date_breaks = "1 day",
    date_labels = "%d/%m",
    timezone = "UTC"
  ) +
  
  scale_y_continuous(
    limits = c(0, 360),
    breaks = c(0, 90, 180, 270, 360),
    labels = c("N", "E", "S", "W", "N")
  ) +
  
  labs(
    title = "Wind Direction at Aarhus Syd and Anholt",
    subtitle = "18-23 October 2023 (UTC)",
    x = "Date (UTC)",
    y = "Direction the wind comes from",
    caption = "Source: DMI metObs, wind_dir_past1h"
  ) +
  
  theme_minimal()


print(plot_2023_direction)


##########################################
# 17. Final results for the report
##########################################

# Maximum hourly wind speeds

print(max_2022)

print(max_2023)


# Show four graphs

print(plot_2022_speed)

print(plot_2022_direction)

print(plot_2023_speed)

print(plot_2023_direction)


##########################################
# 18. Save graphs for Word
##########################################

# Saves graphs in your R working folder

ggsave(
  "Task5_2022_wind_speed.png",
  plot_2022_speed,
  width = 9,
  height = 5
)


ggsave(
  "Task5_2022_wind_direction.png",
  plot_2022_direction,
  width = 9,
  height = 6
)


ggsave(
  "Task5_2023_wind_speed.png",
  plot_2023_speed,
  width = 9,
  height = 5
)


ggsave(
  "Task5_2023_wind_direction.png",
  plot_2023_direction,
  width = 9,
  height = 6
)


##########################################
# Exercise 5.2 finished
##########################################
