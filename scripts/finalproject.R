#To read my file
library(readxl)
library(dplyr)
library(tidyr)
apple <- read_excel("../data/raw/datafinal.xlsx")

#To see summary
names(apple)
summary(apple)
colSums(is.na(apple))

#To rename the column names 
apple <- apple %>%
  rename(
    da = `DA meter`,
    weight_g = Weight,
    size_mm = `Size (mm)`,
    color_percent = `Color%`,
    color_intensity = `Color Int`,
    firmness_1 = Firm1,
    firmness_2 = Firm2,
    seed_color = `Seed Color`,
    ssc = brix,
    starch_index = starch,
    ta = `Titrable Acidity`)

#To average and create a new column "firmness" and remove firmness_1 and firmnesss_2 columns
apple <- apple %>%
  mutate(
    firmness = (firmness_1 + firmness_2) / 2
  ) %>%
  select(-firmness_1, -firmness_2)


# To remove rows with missing value
apple_clean <- apple %>%
  drop_na()

#To save csv format of my cleaned data in "Processed" folder in my local repository.
write.csv(
  apple_clean,
  "../data/processed/apple_clean.csv",
  row.names = FALSE)

#To see how my cleaned data looked
data_clean <- read.csv("../data/processed/apple_clean.csv")
names(data_clean)
summary(data_clean)