# Script: 01_data_cleaning.R
# The purpose of this script is to import raw apple quality data, rename variable names, calculate average firmness, remove incomplete observations, and save cleaned data for analysis


#Load required packages and import raw dataset from repository
library(readxl)
library(dplyr)
library(tidyr)
apple <- read_excel("../data/raw/datafinal.xlsx")

#See dataset structure and missing values
names(apple)
summary(apple)
colSums(is.na(apple))

#Rename the column names to short, consistent names that are easier to reference and to reduce errors 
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

#Average the two firmness measurements so that each fruit has a single firmness value for analysis 
apple <- apple %>%
  mutate(
    firmness = (firmness_1 + firmness_2) / 2
  ) %>%
  select(-firmness_1, -firmness_2)


#Remove incomplete observations to ensure all analyses use the same type of measurements 
apple_clean <- apple %>%
  drop_na()

#See how my cleaned data looked
names(apple_clean)
summary(apple_clean)

#Save cleaned data for next scripts 
saveRDS(
  apple_clean,
  "../data/processed/apple_clean.rds"
)
