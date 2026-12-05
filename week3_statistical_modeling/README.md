# 🧪 Week 3 — Statistical Analysis and Predictive Modeling

[![R](https://img.shields.io/badge/R-4.3.3-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![caret](https://img.shields.io/badge/caret-%E2%9C%93-1f6feb)]()
[![pROC](https://img.shields.io/badge/pROC-%E2%9C%93-1f6feb)]()
[![Status](https://img.shields.io/badge/status-complete-2ea44f)]()

> Formal hypothesis testing, plus two independently built and cross-validated classification models — logistic regression 🤖 and a decision tree 🌳.

⬅️ [Back to main project README](../README.md)

---

## 🖼️ Model Diagnostics at a Glance

<table>
<tr>
<td width="33%"><img src="plots/07_decision_tree.png" width="100%"><sub>🌳 Pruned decision tree</sub></td>
<td width="33%"><img src="plots/09_roc_comparison.png" width="100%"><sub>📉 ROC curve comparison — both models</sub></td>
<td width="33%"><img src="plots/04_confusion_matrix_heatmap.png" width="100%"><sub>🎯 Logistic regression confusion matrix</sub></td>
</tr>
</table>

---

## 📜 Scripts (run in order)

| # | Script | What it does |
|---|--------|---------------|
| 1️⃣ | `01_prepare.R` | Build the final modeling dataset from Week 1's cleaned data |
| 2️⃣ | `02_hypothesis_testing.R` | 🧪 Normality tests, t-tests, chi-square tests, correlation tests |
| 3️⃣ | `03_stat_visuals.R` | 📊 Q-Q plots and boxplots supporting the hypothesis tests |
| 4️⃣ | `04_logistic_model.R` | 🤖 Train/test split, logistic regression, 10-fold cross-validation |
| 5️⃣ | `05_evaluation.R` | 🎯 Confusion matrix, ROC/AUC, residual diagnostics, predictor importance |
| 6️⃣ | `06_decision_tree.R` | 🌳 Decision tree fitting, pruning, evaluation, and model comparison |
| 7️⃣ | `07_screenshots.R` | 🖨️ Generates styled console-output screenshots used in the report |

## 📁 Key files

| Path | Description |
|------|--------------|
| `plots/` | 🖼️ Diagnostic plots (Q-Q, ROC, confusion matrix, decision tree, etc.) |
| `outputs/` | 🖨️ Captured console output for each script |
| `model_comparison.csv` | 📋 Final Logistic Regression vs. Decision Tree metrics table |

---

## 🔑 Key Results

- 🧪 **5 hypothesis tests:** Sex, Pclass, Fare, HasCabin, Embarked all significantly associated with survival (p < 0.05); Age alone was **not** (p = 0.082) — an honest negative result
- 🤖 **Logistic Regression:** 80.3% 10-fold CV accuracy · 79.1% test accuracy · **AUC 0.835**
- 🌳 **Decision Tree:** 79.7% test accuracy · **AUC 0.819**

| Model | Accuracy | Precision | Recall | F1 | AUC |
|-------|----------|-----------|--------|-----|-----|
| 🤖 Logistic Regression | 79.10% | 76.27% | 66.18% | 70.87% | 0.835 |
| 🌳 Decision Tree | 79.66% | 82.00% | 60.29% | 69.49% | 0.819 |

📄 **Full narrative report:** [`../reports/Titanic_Statistical_Modeling_Report.docx`](../reports/Titanic_Statistical_Modeling_Report.docx)

---

## 👤 Author

**Mithun** · [GitHub](https://github.com/Mithun0017) · [LinkedIn](https://linkedin.com/in/Mithun0017) · [Email](mailto:mithun200617@gmail.com)
