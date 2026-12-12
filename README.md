# Apple Variety Evaluation Project

This project analyzes fruit-quality measurements collected from an apple variety evaluation trial conducted at the Penn State Fruit Research and Extension Center (FREC), Biglerville, PA, during the 2026 growing season. 
The repository contains scripts, figures, tables, and reports required to reproduce the analysis.



## Repository contents



- `data/raw/`: Original Excel file 

- `data/processed/`: Location where `apple_clean.rds` is generated after running `01_data_cleaning.R`  

- `reports/`: R Markdown report (`finalproject.Rmd`)

- `output/`: Generated outputs such as figures and tables

- `scripts/`: All the code used for data preparation, analysis, and figure creation


## Requirements



R version: 4.6.1



R packages:

- readxl

- dplyr

- tidyr

- ggplot2

- rmarkdown

- knitr



## Data Access

The dataset was collected during the 2026 growing season at the Penn State Fruit Research and Extension Center (FREC) in Biglerville, Pennsylvania.
The raw dataset is publicly available in this repository under `data/raw/datafinal.xlsx`. The processed dataset can be reproduced by running `scripts/01_data_cleaning.R`.



## Reproducing the Analysis

1. Clone the repository and open the project in RStudio.

2. Install the required R packages.

3. Obtain `datafinal.xlsx` from the author and place it in `data/raw/`.

4. Run:

   `scripts/01_data_cleaning.R`

   This script imports the raw Excel file, performs data cleaning, and creates:

   `data/processed/apple_clean.rds`

5. Run:

   `scripts/02_analysis.R`

   This script performs the analyses, creates figures and summary tables, and saves outputs in:

   `output/`

6. Knit:

   `reports/finalproject.Rmd`

   This generates the final HTML report.


## Notes

Raw data and processed data files are excluded from the repository because they are part of author's thesis research data.

