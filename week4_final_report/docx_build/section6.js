const H = require("./build_doc.js");
const { Paragraph, PageBreak, heading1, heading2, body, bullet } = H;

const section6 = [
  heading1("7. Conclusion"),

  heading2("7.1 Lessons Learned"),
  bullet("Cleaning decisions are modeling decisions in disguise. Choosing to encode Cabin's missingness rather than drop the column, or capping Fare outliers rather than deleting them, were made in Week 1 for data-quality reasons but materially shaped Week 3's model coefficients and Week 2's chart patterns. Treating data cleaning as a purely mechanical first step, separate from analysis, would have undersold how much judgment it actually requires."),
  bullet("Different tools surface different aspects of the same truth. The heatmap (Week 2) communicated the class-sex survival gap instantly and intuitively; the logistic regression's odds ratios (Week 3) quantified that same gap precisely and testably. Neither replaced the other — the project was strongest where visual and statistical evidence were presented together and checked against each other."),
  bullet("Negative results are still results. The non-significant Age t-test could have been quietly dropped from the report to present a cleaner story, but reporting it honestly — alongside the explanation for why Age still belonged in the predictive model — made the overall analysis more credible and more useful than a report that only showcased significant findings."),
  bullet("Two simple, well-understood models, properly validated, can be more trustworthy than one complex model taken on faith. Comparing logistic regression against a decision tree, and seeing both independently converge on the same top predictors, gave more confidence in the sex/class finding than either model's individual performance metric would have alone."),

  heading2("7.2 Challenges Encountered"),
  bullet("Balancing imputation sophistication against overfitting risk: group-wise (Pclass x Sex) median imputation for Age was more informative than a single global median, but it also concentrates imputed values at just six specific numbers, visibly spiking the Week 2 age histogram — a trade-off between statistical sophistication and introducing a detectable artifact, which had to be flagged honestly rather than hidden."),
  bullet("Class imbalance's effect on model evaluation: with only 38.4% of passengers surviving, the default 0.5 classification threshold produced a model that was noticeably better at identifying non-survivors (87.2% specificity) than survivors (66.2% recall) — a real limitation that required explicit discussion rather than being obscured behind a single accuracy figure."),
  bullet("Determining when a chart's story needed statistical confirmation versus when it stood on its own: Week 2's family-size chart looked compelling, but with some family sizes represented by only a handful of passengers (e.g. the 0% survival at family sizes 8 and 11), it required care in Week 3 and this report to avoid overstating a pattern built on small sample counts."),

  heading2("7.3 Future Directions"),
  bullet("Feature engineering from the Name field: extracting passenger titles (Mr., Mrs., Miss., Master) is a well-established way to improve on this dataset, since a title captures age, gender, and marital status information more precisely than the individual fields used here."),
  bullet("Interaction and non-linear terms: an explicit Pclass x Sex interaction term, and a non-linear (e.g. quadratic or binned) treatment of FamilySize, would let the predictive model directly capture two patterns this project could only describe narratively — the compounding class/sex effect (Figure 6) and the family-size sweet spot (Figure 7)."),
  bullet("Ensemble modeling: a random forest or gradient-boosted tree would likely improve on the single decision tree's performance by averaging over many trees, trading away some of the single tree's visual interpretability (Figure 10) for predictive accuracy — a worthwhile trade-off to explore in future work aimed purely at maximizing predictive performance."),
  bullet("Threshold and cost-sensitive tuning: rather than the default 0.5 classification cutoff, a threshold chosen using the ROC curve — or a cost-sensitive training approach that explicitly weights the cost of missing a true survivor against the cost of a false alarm — would let the model be tuned to the priorities of a specific use case rather than a generic default."),
  bullet("External validation: all conclusions here are drawn from a single 891-row dataset. Testing whether the same predictors and effect sizes hold on other passenger-ship or comparable disaster datasets would clarify how much of this project's findings are specific to the Titanic and how much reflects a more general pattern."),

  heading2("7.4 Closing Statement"),
  body(
    "This four-week project set out to demonstrate that rigorous data analysis is not a single step but a connected sequence of justified decisions — from how a missing value is filled, to which chart best answers a given question, to which statistical test is appropriate for a given distribution, to how a model's performance is honestly reported including its limitations. Every number in this report traces back through that chain to a specific, documented, reproducible decision in an R script. The Titanic dataset's central finding — that sex and class overwhelmingly shaped who survived — was not a surprising discovery by the end of this process, but the value of the project was never in the discovery itself. It was in building a complete, defensible, and transparent pipeline capable of reaching that conclusion reliably, and capable of being trusted precisely because every step along the way can be inspected, questioned, and reproduced."
  ),
  new Paragraph({ children: [new PageBreak()] }),
];

module.exports = { section6 };
