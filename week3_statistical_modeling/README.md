# Week 3 — Statistical Analysis and Predictive Modeling

## Scripts (run in order)
1. `01_prepare.R` — build the final modeling dataset from Week 1's cleaned data
2. `02_hypothesis_testing.R` — normality tests, t-tests, chi-square tests, correlation tests
3. `03_stat_visuals.R` — Q-Q plots and boxplots supporting the hypothesis tests
4. `04_logistic_model.R` — train/test split, logistic regression, 10-fold cross-validation
5. `05_evaluation.R` — confusion matrix, ROC/AUC, residual diagnostics, predictor importance
6. `06_decision_tree.R` — decision tree fitting, pruning, evaluation, and model comparison
7. `07_screenshots.R` — generates styled console-output screenshots used in the report

## Key files
- `plots/` — diagnostic plots (Q-Q, ROC, confusion matrix, decision tree, etc.)
- `outputs/` — captured console output for each script
- `model_comparison.csv` — final Logistic Regression vs. Decision Tree metrics table

## Key results
- 5 hypothesis tests: Sex, Pclass, Fare, HasCabin, Embarked all significantly
  associated with survival (p < 0.05); Age alone was not (p = 0.082)
- Logistic Regression: 80.3% 10-fold CV accuracy, 79.1% test accuracy, AUC 0.835
- Decision Tree: 79.7% test accuracy, AUC 0.819
- Full narrative report: `../reports/Titanic_Statistical_Modeling_Report.docx`
