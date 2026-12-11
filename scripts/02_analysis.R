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
    x = reorder(variety, mean_ssc),
    y = mean_ssc
  )
) +
  geom_col(
    fill = "#2C7FB8",
    color = "black",   # border around bars
    width = 0.7
  ) +
  geom_text(
    aes(label = round(mean_ssc, 2)),
    vjust = -0.4,
    size = 4
  ) +
  labs(
    title = "Average Soluble Solids Content (SSC) by Apple Variety",
    x = "Apple Variety",
    y = "SSC (°Brix)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.title = element_text(face = "bold"),
    panel.border = element_rect(
      color = "black",
      fill = NA,
      linewidth = 0.8
    )
  ) +
  expand_limits(y = max(quality_summary$mean_ssc) + 0.5)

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
  geom_point(
    color = "#2C7FB8",
    size = 3,
    alpha = 0.7
  ) +
  geom_smooth(
    method = "lm",
    color = "red",
    fill = "pink",
    linewidth = 1.2
  ) +
  labs(
    title = "Relationship Between DA Meter Reading and SSC",
    x = "DA Meter Reading",
    y = "SSC (°Brix)"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(
      face = "bold",
      hjust = 0.5
    ),
    axis.title = element_text(
      face = "bold"
    ),
    panel.border = element_rect(
      color = "black",
      fill = NA,
      linewidth = 0.8
    )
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
    size = 5,
    color = "darkgreen"
  ) +
  geom_text(
    vjust = -0.8,
    size = 4
  ) +
  labs(
    title = "Post-Harvest Storage Potential of Apple Varieties",
    x = "Average DA Meter Reading",
    y = "Average Firmness"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(
      face = "bold",
      hjust = 0.5
    ),
    axis.title = element_text(
      face = "bold"
    ),
    panel.border = element_rect(
      color = "black",
      fill = NA,
      linewidth = 0.8
    )
  ) +
  expand_limits(
    x = max(storage_summary$mean_da) + 0.02,
    y = max(storage_summary$mean_firmness) + 0.2
  )

plot3

#Save the plot 3
ggsave(
  "../output/plot3_storage.png",
  plot3,
  width = 8,
  height = 5
)

