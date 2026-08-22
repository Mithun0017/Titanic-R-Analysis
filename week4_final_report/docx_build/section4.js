const H = require("./build_doc.js");
const {
  Paragraph, heading1, heading2, heading3, body, bullet,
  imageParagraph, codeBlock, simpleTable,
} = H;

const IMG = (name) => `/home/claude/titanic_capstone/docx_build/${name}`;

const section4 = [
  heading1("5. Statistical Analysis and Predictive Modeling"),
  body(
    "Week 3 tested whether the patterns Week 2's charts suggested held up to formal statistical scrutiny, then built predictive models to classify survival from the cleaned features. This section summarizes the key tests and both models; full test statistics, diagnostic plots, and code are in the Week 3 deliverable."
  ),

  heading2("5.1 Hypothesis Testing Summary"),
  body(
    "Five hypotheses were tested, each preceded by the relevant assumption checks (normality via Shapiro-Wilk, equal variance via Levene's test) rather than applied blindly:"
  ),
  simpleTable(
    ["Test", "Result", "Conclusion"],
    [
      ["Age by survival (Welch t-test)", "t = 1.74, p = 0.082", "Not significant — Age alone is a weak discriminator"],
      ["Fare by survival (Welch t-test)", "t = -9.37, p < 0.0001", "Highly significant — survivors paid notably more"],
      ["Sex x Survival (chi-square)", "X-sq = 260.72, p < 2.2e-16", "Strongest categorical association in the dataset"],
      ["Pclass x Survival (chi-square)", "X-sq = 102.89, p < 2.2e-16", "Strong, significant association"],
      ["Age vs Fare (correlation)", "r = 0.179, p < 0.0001", "Statistically significant but practically weak — no multicollinearity concern"],
    ],
    [3000, 2600, 3226]
  ),
  new Paragraph({ spacing: { after: 160 } }),
  body(
    "The Age result is worth highlighting specifically: despite Week 2's age-group chart showing young children with elevated survival, a simple two-group mean comparison (survivors vs. non-survivors) found no significant overall Age difference. This is not a contradiction — it demonstrates that Age's effect is concentrated in a specific sub-group (early childhood) rather than present as a uniform trend across all ages, a nuance only a formal test, not a chart alone, could confirm precisely."
  ),

  heading2("5.2 Predictive Model 1: Logistic Regression"),
  ...imageParagraph(IMG("wk3_logit_summary.png"), 500, 271, "Figure 9. Logistic regression coefficient summary."),
  body(
    "A logistic regression model was trained on an 80% stratified training split (714 rows) and validated with 10-fold cross-validation, achieving 80.3% mean cross-validated accuracy (SD 3.6%) before ever touching the 20% held-out test set. Odds ratios confirmed the direction and scale of each effect: being male cut survival odds by roughly 94% relative to female, each additional passenger class cut odds by roughly 56%, and having a recorded cabin roughly doubled survival odds — all holding the other variables constant. Multicollinearity was ruled out via Variance Inflation Factors (all well below the common threshold of 5)."
  ),

  heading2("5.3 Predictive Model 2: Decision Tree (Comparison)"),
  ...imageParagraph(IMG("wk3_tree.png"), 540, 353, "Figure 10. The pruned decision tree, selected via 10-fold cross-validation and the 1-SE rule."),
  body(
    "A decision tree was built as an independent second model, both to cross-validate the logistic regression's findings using a different algorithm and to produce an easily explainable, rule-based alternative. Its very first split is on Sex — the same variable the logistic regression ranked as by far the most influential — providing independent, algorithm-agnostic confirmation that sex genuinely dominates the data rather than being an artifact of one modeling choice."
  ),

  heading2("5.4 Model Evaluation and Comparison"),
  simpleTable(
    ["Model", "Accuracy", "Precision", "Recall", "F1", "AUC"],
    [
      ["Logistic Regression", "79.10%", "76.27%", "66.18%", "70.87%", "0.835"],
      ["Decision Tree", "79.66%", "82.00%", "60.29%", "69.49%", "0.819"],
    ],
    [2200, 1500, 1600, 1400, 1200, 1526]
  ),
  new Paragraph({ spacing: { after: 160 } }),
  ...imageParagraph(IMG("wk3_confusion.png"), 340, 276, "Figure 11. Logistic regression confusion matrix (test set, n=177)."),
  ...imageParagraph(IMG("wk3_roc.png"), 340, 297, "Figure 12. ROC curve for the logistic regression model (test set AUC = 0.835)."),
  body(
    "Both models perform comparably overall, with a meaningful trade-off: the decision tree is more conservative (higher precision, lower recall), while logistic regression identifies more true survivors at the cost of more false positives. Logistic regression was recommended as the primary model given its narrow AUC advantage, more stable cross-validated performance, and directly interpretable coefficients — with the decision tree retained as a complementary, easy-to-explain check."
  ),
  ...imageParagraph(IMG("wk3_predictor_importance.png"), 460, 281, "Figure 13. Predictors ranked by statistical importance (|z-value|) in the logistic regression model."),
];

module.exports = { section4 };
