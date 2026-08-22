# Titanic Passenger Data: End-to-End Analysis in R

A four-week, end-to-end data analysis project conducted entirely in R, using the
Titanic passenger dataset as a single continuous case study across data cleaning,
visualization, statistical inference, and predictive modeling.

Each week's work builds directly on the week before it: Week 1's cleaned dataset
feeds Week 2's charts, whose patterns are formally tested and modeled in Week 3,
and all three are synthesized into one final report in Week 4.

## Project Structure

```
titanic-r-analysis/
├── week1_data_cleaning/        # Data cleaning & preliminary analysis
│   ├── data/                   # Raw and cleaned CSV files
│   ├── scripts/                # R scripts (01-04)
│   ├── plots/                  # Generated charts & console screenshots
│   └── outputs/                # Captured console output (.txt) per script
│
├── week2_visualization/        # Data visualization & insight communication
│   ├── scripts/                # R scripts (01-08)
│   ├── plots/                  # 13 visualizations (ggplot2, base R, lattice)
│   └── outputs/                # Captured console output per script
│
├── week3_statistical_modeling/ # Statistical analysis & predictive modeling
│   ├── scripts/                # R scripts (01-07)
│   ├── plots/                  # Diagnostic plots & model visuals
│   ├── outputs/                # Captured console output per script
│   └── model_comparison.csv    # Logistic Regression vs. Decision Tree metrics
│
├── week4_final_report/         # Final report build source
│   └── docx_build/             # Node.js (docx) scripts that assemble the final .docx
│
├── reports/                    # All four final Word deliverables
│   ├── Titanic_Data_Cleaning_Report.docx
│   ├── Titanic_Visualization_Report.docx
│   ├── Titanic_Statistical_Modeling_Report.docx
│   └── Titanic_Comprehensive_Final_Report.docx   <- Week 4 capstone report
│
└── README.md
```

## Dataset

The Titanic passenger dataset (891 records, 12 original columns) from the Kaggle
"Titanic: Machine Learning from Disaster" competition, retrieved via the public
[datasciencedojo/datasets](https://github.com/datasciencedojo/datasets) GitHub
mirror. It combines numeric, binary, and categorical variables with authentic,
non-uniform missing data — a realistic dataset for demonstrating a full cleaning,
visualization, and modeling pipeline.

## Summary of Work by Week

### Week 1 — Data Cleaning and Preliminary Analysis
- Diagnosed missing values (Cabin 77.1%, Age 19.9%, Embarked 0.2%) and treated
  each with a strategy suited to its severity: group-median imputation (Age),
  mode imputation (Embarked), and a derived `HasCabin` indicator (Cabin).
- Detected and capped Fare outliers using the IQR rule.
- Normalized numeric features (min-max and z-score) and encoded categorical
  variables (binary, one-hot, ordinal).
- Output: a fully cleaned dataset (891 rows, 25 columns, zero missing values).

### Week 2 — Data Visualization and Insight Communication
- Built 13 visualizations across **ggplot2**, **base R graphics**, and
  **lattice** — donut/bar charts, histograms, density plots, scatter plots,
  boxplots, trend line charts, a heatmap, a mosaic plot, and trellis plots.
- Surfaced key patterns: the compounding effect of class and sex on survival,
  and a non-linear "sweet spot" in survival rate by family size.

### Week 3 — Statistical Analysis and Predictive Modeling
- Ran 5 hypothesis tests (Shapiro-Wilk, Welch t-tests, Wilcoxon, chi-square,
  correlation tests) with explicit assumption checks.
- Built and validated a **logistic regression** model (10-fold CV accuracy
  80.3%, test AUC 0.835) with odds ratios, VIF checks, and residual diagnostics.
- Built a **decision tree** as an independent comparison model (test AUC 0.819).
- Compared both models on accuracy, precision, recall, F1, and AUC.

### Week 4 — Comprehensive Data Analysis Reporting and Presentation
- Synthesized all three weeks into a single, cohesive final report tracing how
  cleaning decisions shaped visualization patterns, which shaped hypotheses,
  which shaped the final predictive models.
- Includes a Discussion section on statistical vs. practical significance and
  broader implications, plus a Conclusion covering lessons learned, challenges,
  and future directions.

## Tools

R 4.3.3, with `dplyr`, `ggplot2`, `lattice`, `corrplot`, `car`, `lmtest`,
`caret`, `pROC`, `rpart`, `gridExtra`. Final reports assembled as `.docx` using
Node.js and the `docx` package.

## Reproducibility

All random processes use a fixed seed (`set.seed(123)`). Each week's cleaned
output is the direct input to the next week's scripts, so the entire pipeline
can be re-run end-to-end from the raw CSV in `week1_data_cleaning/data/titanic.csv`.
