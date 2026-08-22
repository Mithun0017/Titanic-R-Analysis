# 🚢 Titanic Passenger Data: End-to-End Analysis in R

![R](https://img.shields.io/badge/R-4.3.3-276DC3?logo=r&logoColor=white)
![ggplot2](https://img.shields.io/badge/viz-ggplot2%20%7C%20base%20R%20%7C%20lattice-1f6feb)
![Status](https://img.shields.io/badge/status-complete-2ea44f)
![License](https://img.shields.io/badge/license-MIT-lightgrey)

A four-week, end-to-end data analysis project conducted entirely in **R**, using the Titanic passenger dataset as a single continuous case study across data cleaning 🧹, visualization 📊, statistical inference 🧪, and predictive modeling 🤖.

Each week's work builds directly on the week before it: Week 1's cleaned dataset feeds Week 2's charts, whose patterns are formally tested and modeled in Week 3, and all three are synthesized into one final report in Week 4.

---

## ✨ Highlights

<table>
<tr>
<td width="33%">

**The core finding**
<img src="week2_visualization/plots/09_heatmap_class_sex.png" width="100%">
<sub>Survival rate by class × sex — a ~7x gap between 1st-class women (96.8%) and 3rd-class men (13.5%)</sub>

</td>
<td width="33%">

**The unexpected pattern**
<img src="week2_visualization/plots/08_line_survival_by_family_size.png" width="100%">
<sub>Survival peaks at family size 4 — not a simple "alone vs. together" story</sub>

</td>
<td width="33%">

**The predictive model**
<img src="week3_statistical_modeling/plots/03_roc_curve.png" width="100%">
<sub>Logistic regression, test-set AUC = 0.835</sub>

</td>
</tr>
</table>

---

## 🗂️ Project Structure

```
Titanic-R-Analysis/
├── week1_data_cleaning/        🧹 Data cleaning & preliminary analysis
│   ├── data/                   Raw and cleaned CSV files
│   ├── scripts/                R scripts (01-04)
│   ├── plots/                  Generated charts & console screenshots
│   └── outputs/                Captured console output (.txt) per script
│
├── week2_visualization/        📊 Data visualization & insight communication
│   ├── scripts/                R scripts (01-08)
│   ├── plots/                  13 visualizations (ggplot2, base R, lattice)
│   └── outputs/                Captured console output per script
│
├── week3_statistical_modeling/ 🧪 Statistical analysis & predictive modeling
│   ├── scripts/                R scripts (01-07)
│   ├── plots/                  Diagnostic plots & model visuals
│   ├── outputs/                Captured console output per script
│   └── model_comparison.csv    Logistic Regression vs. Decision Tree metrics
│
├── week4_final_report/         📝 Final report build source
│   └── docx_build/             Node.js (docx) scripts that assemble the final .docx
│
├── reports/                    📄 All four final Word deliverables
│   ├── Titanic_Data_Cleaning_Report.docx
│   ├── Titanic_Visualization_Report.docx
│   ├── Titanic_Statistical_Modeling_Report.docx
│   └── Titanic_Comprehensive_Final_Report.docx   ⭐ Week 4 capstone report
│
└── README.md
```

---

## 🎯 Dataset

The Titanic passenger dataset (891 records, 12 original columns) from the Kaggle *"Titanic: Machine Learning from Disaster"* competition, retrieved via the public [datasciencedojo/datasets](https://github.com/datasciencedojo/datasets) GitHub mirror. It combines numeric, binary, and categorical variables with authentic, non-uniform missing data — a realistic dataset for demonstrating a full cleaning, visualization, and modeling pipeline.

---

## 📅 Summary of Work by Week

### 🧹 Week 1 — Data Cleaning and Preliminary Analysis
- Diagnosed missing values (Cabin 77.1%, Age 19.9%, Embarked 0.2%) and treated each with a strategy suited to its severity: group-median imputation (Age), mode imputation (Embarked), and a derived `HasCabin` indicator (Cabin).
- Detected and capped Fare outliers using the IQR rule.
- Normalized numeric features (min-max and z-score) and encoded categorical variables (binary, one-hot, ordinal).
- **Output:** a fully cleaned dataset (891 rows, 25 columns, zero missing values). ✅

<img src="week1_data_cleaning/plots/01_missing_values.png" width="45%"> <img src="week1_data_cleaning/plots/02_outliers_fare_age.png" width="45%">

### 📊 Week 2 — Data Visualization and Insight Communication
- Built 13 visualizations across **ggplot2**, **base R graphics**, and **lattice** — donut/bar charts, histograms, density plots, scatter plots, boxplots, trend line charts, a heatmap, a mosaic plot, and trellis plots.
- Surfaced key patterns: the compounding effect of class and sex on survival, and a non-linear "sweet spot" in survival rate by family size.

<img src="week2_visualization/plots/02_grouped_bar_sex_class.png" width="45%"> <img src="week2_visualization/plots/10_baseR_mosaic_class_survival.png" width="45%">

### 🧪 Week 3 — Statistical Analysis and Predictive Modeling
- Ran 5 hypothesis tests (Shapiro-Wilk, Welch t-tests, Wilcoxon, chi-square, correlation tests) with explicit assumption checks.
- Built and validated a **logistic regression** model (10-fold CV accuracy 80.3%, test AUC 0.835) with odds ratios, VIF checks, and residual diagnostics.
- Built a **decision tree** 🌳 as an independent comparison model (test AUC 0.819).
- Compared both models on accuracy, precision, recall, F1, and AUC.

<img src="week3_statistical_modeling/plots/07_decision_tree.png" width="60%">

### 📝 Week 4 — Comprehensive Data Analysis Reporting and Presentation
- Synthesized all three weeks into a single, cohesive final report tracing how cleaning decisions shaped visualization patterns, which shaped hypotheses, which shaped the final predictive models.
- Includes a Discussion section on statistical vs. practical significance and broader implications, plus a Conclusion covering lessons learned, challenges, and future directions.

---

## 🛠️ Tools

**R 4.3.3** — `dplyr`, `ggplot2`, `lattice`, `corrplot`, `car`, `lmtest`, `caret`, `pROC`, `rpart`, `gridExtra`
**Reporting** — Node.js + the [`docx`](https://www.npmjs.com/package/docx) package for final `.docx` assembly

---

## 🔁 Reproducibility

All random processes use a fixed seed (`set.seed(123)`). Each week's cleaned output is the direct input to the next week's scripts, so the entire pipeline can be re-run end-to-end from the raw CSV in `week1_data_cleaning/data/titanic.csv`.

---

## 👤 Author

**Mithun**
B.Tech CSE Student, SRM Institute of Science and Technology (SRM IST), Chennai
📍 Mumbai, India

[![GitHub](https://img.shields.io/badge/GitHub-Mithun0017-181717?logo=github&logoColor=white)](https://github.com/Mithun0017)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Mithun0017-0A66C2?logo=linkedin&logoColor=white)](https://linkedin.com/in/Mithun0017)
[![Email](https://img.shields.io/badge/Email-mithun0017%40gmail.com-D14836?logo=gmail&logoColor=white)](mailto:mithun0017@gmail.com)

*Building a multidisciplinary technical portfolio across AI/ML, data science, cloud, and full-stack development.*

---

<div align="center">
⭐ If you found this project useful or interesting, consider giving it a star!
</div>
