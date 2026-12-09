# Script: 02_analysis.R

# Purpose: Analyze fruit quality traits and create summary tables and figures that answer the project questions

#Load packages and cleaned data
library(dplyr)
library(ggplot2)
apple_clean <- readRDS(
  "../data/processed/apple_clean.rds"
)

#To answer first question: Which variety has the highest overall quality?
#Create cultivar summary table
quality_summary <- apple_clean %>%
  group_by(variety) %>%
  summarise(
    mean_ssc = mean(ssc),
    mean_firmness = mean(firmness),
    mean_weight = mean(weight_g),
    mean_da = mean(da),
    mean_ta = mean(ta),
    n = n()
  )
quality_summary

#Save the summary table
saveRDS(
  quality_summary,
  "../output/quality_summary.rds"
)

#Create plot for variety and SSC
plot1 <- ggplot(
  quality_summary,
  aes(
    x = mean_ssc,
    y = reorder(variety, mean_ssc)
  )
) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Average SSC by Variety",
    x = "SSC (°Brix)",
    y = "Variety"
  )

plot1

#Save the plot
ggsave(
  "../output/plot1_ssc.png",
  plot1,
  width = 8,
  height = 5
)

#To answer question two:To know the relationship between DA and SSC