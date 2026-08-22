const H = require("./build_doc.js");
const { Paragraph, heading1, heading2, body, simpleTable } = H;

const appendix = [
  heading1("Appendix: Consolidated Code Reference"),
  body(
    "Representative, annotated R code excerpts appear throughout this report alongside the findings they produced. The complete, runnable scripts for every step — including full model diagnostics, all thirteen visualizations, and every hypothesis test — are provided in full in the three corresponding weekly deliverables. This appendix serves as an index mapping each phase of this report to its source script, so any result here can be traced back to exact, reproducible code."
  ),

  heading2("A.1 Week 1 — Data Cleaning Scripts"),
  simpleTable(
    ["Script", "Purpose"],
    [
      ["01_load_inspect.R", "Load raw data; initial str()/summary() inspection"],
      ["02_missing_values.R", "Diagnose and quantify missing values by column"],
      ["03_cleaning.R", "Impute missing values, detect/cap outliers, normalize, encode categoricals"],
      ["04_eda.R", "Post-cleaning exploratory analysis: correlation matrix, summary visuals"],
    ],
    [3000, 6026]
  ),
  new Paragraph({ spacing: { after: 160 } }),

  heading2("A.2 Week 2 — Visualization Scripts"),
  simpleTable(
    ["Script", "Purpose"],
    [
      ["01_overview.R", "Reload cleaned data; derive FamilySize feature"],
      ["02_composition.R", "Donut chart and grouped bar chart (ggplot2)"],
      ["03_distributions.R", "Histogram and density plot (ggplot2)"],
      ["04_relationships.R", "Scatter plot and boxplot (ggplot2)"],
      ["05_trends.R", "Survival-rate line charts by age group and family size (ggplot2)"],
      ["06_heatmap.R", "Survival-rate heatmap by class and sex (ggplot2)"],
      ["07_baseR.R", "Mosaic plot and grouped barplot (base R graphics)"],
      ["08_lattice.R", "Trellis scatter plot and box-and-whisker plot (lattice)"],
    ],
    [3000, 6026]
  ),
  new Paragraph({ spacing: { after: 160 } }),

  heading2("A.3 Week 3 — Statistical Analysis & Modeling Scripts"),
  simpleTable(
    ["Script", "Purpose"],
    [
      ["01_prepare.R", "Build the final modeling dataset from cleaned Week 1 data"],
      ["02_hypothesis_testing.R", "Normality tests, t-tests, chi-square tests, correlation tests"],
      ["03_stat_visuals.R", "Q-Q plots and boxplots supporting the hypothesis tests"],
      ["04_logistic_model.R", "Train/test split, logistic regression fitting, 10-fold cross-validation"],
      ["05_evaluation.R", "Confusion matrix, ROC/AUC, residual diagnostics, predictor importance"],
      ["06_decision_tree.R", "Decision tree fitting, pruning, evaluation, and model comparison"],
    ],
    [3000, 6026]
  ),
  new Paragraph({ spacing: { after: 160 } }),

  heading2("A.4 Reproducibility Notes"),
  body(
    "All random processes (train/test splitting, cross-validation fold assignment) used a fixed random seed (set.seed(123)) to ensure results are exactly reproducible on re-run. All scripts read from and write to explicit, relative file paths, and each week's cleaned output (e.g. titanic_cleaned.csv) is the direct, unmodified input to the following week's scripts, so the entire four-week pipeline can be re-executed end-to-end from the original raw CSV file."
  ),
];

module.exports = { appendix };
