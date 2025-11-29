# 1. Install once 
install.packages("readr")

# 2. Load the package
library(readr)
library(dplyr)
library(tidyverse)

# 3. Read the file 
airbnb <- read_csv("airbnb_nyc_listings.csv")

# 4. Inspect
View(airbnb)
str(airbnb)
names(airbnb)
summary(airbnb)

#converting columns into proper types

airbnb_clean <- airbnb %>%
  mutate(
    neighbourhood_group = as.factor(neighbourhood_group),
    neighbourhood       = as.factor(neighbourhood),
    room_type           = as.factor(room_type),
    last_review         = as.Date(last_review)   # it’s already YYYY-MM-DD format
  )

str(airbnb_clean)

#removing rows with missing values

airbnb_clean <- airbnb_clean %>%
  filter(!is.na(price), price > 0)

airbnb_clean <- airbnb_clean %>%
  mutate(
    reviews_per_month = ifelse(is.na(reviews_per_month), 0, reviews_per_month)
  )

#checking for missing values
colSums(is.na(airbnb_clean))

#checking numeric and categorical values

numeric_vars <- c(
  "price",
  "minimum_nights",
  "number_of_reviews",
  "reviews_per_month",
  "calculated_host_listings_count",
  "availability_365",
  "latitude",
  "longitude"
)

categorical_vars <- c(
  "neighbourhood_group",
  "neighbourhood",
  "room_type"
)

sapply(airbnb_clean[numeric_vars], class)
sapply(airbnb_clean[categorical_vars], class)



