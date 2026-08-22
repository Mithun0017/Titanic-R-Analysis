# Week 1 — Data Cleaning and Preliminary Analysis

## Scripts (run in order)
1. `01_load_inspect.R` — load the raw dataset, inspect structure with `str()`/`summary()`
2. `02_missing_values.R` — quantify and visualize missing values by column
3. `03_cleaning.R` — impute missing values, detect/cap outliers, normalize, encode categoricals
4. `04_eda.R` — post-cleaning exploratory analysis (correlation matrix, summary visuals)

## Key files
- `data/titanic.csv` — raw input dataset
- `data/titanic_cleaned.csv` — cleaned output (891 rows, 25 columns, 0 missing values)
- `plots/` — all generated charts and console-output screenshots
- `outputs/` — captured console output (`.txt`) for each script, for review without re-running R

## Key results
- Missing values: Cabin 77.1%, Age 19.9%, Embarked 0.2% — each resolved with a
  column-appropriate strategy (see the full report for rationale).
- Outliers: Fare had 116 outliers (13.0%), capped via the IQR rule; Age had 33 (3.7%), left untouched.
- Full narrative report: `../reports/Titanic_Data_Cleaning_Report.docx`
