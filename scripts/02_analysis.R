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
correlation_result <- cor.test(
  apple_clean$da,
  apple_clean$ssc
)

correlation_result

#Save the correlation result
saveRDS(
  correlation_result,
  "../output/correlation_result.rds"
)

#Create a correlation graph between DA and SSC
plot2 <- ggplot(
  apple_clean,
  aes(
    x = da,
    y = ssc
  )
) +
  geom_point(alpha = 0.6) +
  geom_smooth(
    method = "lm",
    color = "red"
  ) +
  labs(
    title = "Relationship Between DA Meter Reading and SSC",
    x = "DA Meter Reading",
    y = "SSC (°Brix)"
  )

plot2

#Save the plot
ggsave(
  "../output/plot2_DA_SSC.png",
  plot2,
  width = 8,
  height = 5
)

#To answer question 3: Storage potential of different varieties
storage_summary <- apple_clean %>%
  group_by(variety) %>%
  summarise(
    mean_firmness = mean(firmness),
    mean_da = mean(da)
  )
storage_summary

#Save the summary
saveRDS(
  storage_summary,
  "../output/storage_summary.rds"
)

#Create plot 3
plot3 <- ggplot(
  storage_summary,
  aes(
    x = mean_da,
    y = mean_firmness,
    label = variety
  )
) +
  geom_point(
    size = 4,
    color = "darkgreen"
  ) +
  geom_text(vjust = -0.5) +
  labs(
    title = "Storage Potential of Apple Varieties",
    x = "Average DA Reading",
    y = "Average Firmness"
  )

plot3

#Save the plot 3
ggsave(
  "../output/plot3_storage.png",
  plot3,
  width = 8,
  height = 5
)

