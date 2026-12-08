# Final Project



This project analyzes fruit-quality measurements from an apple variety trial at the Penn State Fruit Research and Extension Center (FREC), Biglerville, PA, during the 2026 growing season. It addresses:



1. Which apple variety in this dataset has the highest overall fruit quality based on SSC, firmness, fruit weight, acidity, and DA meter readings?

2. Is there any relationship between various parameters such as DA meter reading and Soluble Sugar Content (SSC) in the dataset?

3. Which apple variety shows greater post-harvest storage potential shown by associated characters such as higher firmness and favorable DA meter readings?



## Repository contents



- `data/raw/`: Original Excel file (restricted thesis data)

- `data/processed/`: Path where `apple_clean.rds`is generated after running `01_data_cleaning.R`   (not included)

- `reports/`: R Markdown report (`finalproject.Rmd`)

- `output/`: Generated outputs such as figures and tables

- `scripts/`: All the code used



## Requirements



R version: 4.6.1



R packages:

- readxl

- dplyr

- tidyr

- rmarkdown

- knitr



## Data access



The data were collected by members of Dr. Sara Serra's lab at the FREC. The data are part of the author's thesis research; they are not publicly available in this repository. Researchers interested in reproducing the analysis will be provided the data upon request by contacting Mukesh Pant (mqp6087@psu.edu).



## How to run



1. Clone the repository and open the folder in RStudio.

2. Install the packages listed above.

3. Obtain the data `datafinal.xlsx` from the author and place it in `data/raw/`.

4. Run `scripts/01_data_cleaning.R` to create the cleaned dataset `data/processed/apple_clean.rds`.

5. Open `reports/finalproject.Rmd` and click **Knit**.

6. The report reads `data/processed/apple_clean.rds` and opens the HTML report.



## Data processing decisions



- Columns were renamed for clarity.

- The two firmness readings were averaged into one `firmness` column.

- Rows with missing values were removed with `drop_na()`.

-The cleaned dataset was saved as `apple_clean.rds` to help subsequent scripts.

