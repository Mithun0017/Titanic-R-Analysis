# 🧹 Week 1 — Data Cleaning and Preliminary Analysis

[![R](https://img.shields.io/badge/R-4.3.3-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![Status](https://img.shields.io/badge/status-complete-2ea44f)]()

> Turning a raw, messy Titanic dataset into a fully cleaned, analysis-ready one — zero missing values, outliers treated, features normalized and encoded.

⬅️ [Back to main project README](../README.md)

---

## 🖼️ Before & After

<img src="plots/01_missing_values.png" width="48%"> <img src="plots/02_outliers_fare_age.png" width="48%">

<sub>Left: missing values by column in the raw data. Right: Fare before/after outlier capping, and Age post-imputation.</sub>

---

## 📜 Scripts (run in order)

| # | Script | What it does |
|---|--------|---------------|
| 1️⃣ | `01_load_inspect.R` | Load the raw dataset, inspect structure with `str()` / `summary()` |
| 2️⃣ | `02_missing_values.R` | Quantify and visualize missing values by column |
| 3️⃣ | `03_cleaning.R` | Impute missing values, detect/cap outliers, normalize, encode categoricals |
| 4️⃣ | `04_eda.R` | Post-cleaning exploratory analysis (correlation matrix, summary visuals) |

## 📁 Key files

| Path | Description |
|------|--------------|
| `data/titanic.csv` | 📥 Raw input dataset |
| `data/titanic_cleaned.csv` | 📤 Cleaned output (891 rows, 25 columns, **0** missing values) |
| `plots/` | 🖼️ All generated charts and console-output screenshots |
| `outputs/` | 🖨️ Captured console output (`.txt`) for each script — review without re-running R |

---

## 🔑 Key Results

- 🕳️ **Missing values:** Cabin 77.1% · Age 19.9% · Embarked 0.2% — each resolved with a column-appropriate strategy (see the full report for rationale)
- 📈 **Outliers:** Fare had 116 outliers (13.0%), capped via the IQR rule; Age had 33 (3.7%), left untouched as plausible values
- ✅ **Result:** a fully cleaned, zero-missing-value dataset ready for Week 2's visualizations

📄 **Full narrative report:** [`../reports/Titanic_Data_Cleaning_Report.docx`](../reports/Titanic_Data_Cleaning_Report.docx)

---

## 👤 Author

**Mithun** · [GitHub](https://github.com/Mithun0017) · [LinkedIn](https://linkedin.com/in/mithun0017) · [Email](mailto:mithun200617@gmail.com)
