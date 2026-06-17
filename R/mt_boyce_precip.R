# Author: Michael Dear
# Date: 2024-06-17
# Description: This script compares the Mt Boyce mean monthly   precipitation data for the years 2000 to 2019, and 2020 to 2025.

# Load necessary libraries
library(tidyverse)

# Load the data
precip_data <- read_csv("data/IDCJAC0001_063292_Data1.csv")

# Data cleaning and preparation
precip_data <- precip_data %>%
  filter(Year >= 2000 & Year <= 2025) 

# Calculate mean monthly precipitation for the two periods
precip_summary <- precip_data %>%
  group_by(Month) %>%
  summarise(mean_precip_2000_2019 = mean(Precipitation[Year >= 2000 & Year <= 2019], na.rm = TRUE),
            mean_precip_2020_2025 = mean(Precipitation[Year >= 2020 & Year <= 2025], na.rm = TRUE))    
