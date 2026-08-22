const H = require("./build_doc.js");
const {
  Paragraph, TextRun, AlignmentType, PageBreak,
  heading1, heading2, body, bullet, imageParagraph, simpleTable, NAVY, ACCENT,
} = H;

const IMG = (name) => `/home/claude/titanic_capstone/docx_build/${name}`;

const titlePage = [
  new Paragraph({ spacing: { before: 1200 }, children: [] }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    children: [new TextRun({ text: "From Raw Data to Predictive Insight", bold: true, size: 44, color: NAVY })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 120, after: 200 },
    children: [new TextRun({ text: "A Comprehensive R-Based Data Analysis of the Titanic Passenger Dataset", bold: true, size: 30, color: ACCENT })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 100, after: 500 },
    children: [new TextRun({ text: "Final Consolidated Report — Data Cleaning, Visualization, and Predictive Modeling", size: 24, italics: true, color: "555555" })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 700 },
    children: [new TextRun({ text: "Week 4 Task: Comprehensive Data Analysis Reporting and Presentation", size: 24, italics: true })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 700 },
    children: [new TextRun({ text: "Prepared by: Mithun", size: 22 })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 120 },
    children: [new TextRun({ text: "Tool used: R (v4.3.3) — dplyr, ggplot2, lattice, caret, pROC, car, rpart", size: 22 })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 120 },
    children: [new TextRun({ text: "Consolidates Weeks 1-3: Data Cleaning, Visualization, and Statistical Modeling", size: 22 })],
  }),
  new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { before: 120 },
    children: [new TextRun({ text: "August 2026", size: 22, color: "666666" })],
  }),
  new Paragraph({ children: [new PageBreak()] }),
];

const executiveSummary = [
  heading1("Executive Summary"),
  body(
    "This report consolidates a four-week, end-to-end data analysis project conducted entirely in R, using the Titanic passenger dataset as a consistent case study across every phase: cleaning, visualization, statistical inference, and predictive modeling. Rather than treating each week as an isolated exercise, this report traces a single analytical thread from raw, imperfect data through to a validated predictive model, showing how each phase's decisions shaped the next."
  ),
  body(
    "Starting from a raw dataset with substantial missingness (Cabin: 77%, Age: 20%) and unaddressed outliers, a documented cleaning process produced a fully usable dataset of 891 passengers with zero missing values. Thirteen visualizations across three R plotting systems (ggplot2, base R, and lattice) then surfaced clear behavioral patterns — most notably that sex and passenger class were overwhelming determinants of survival, and that family size showed a non-obvious \"sweet spot\" rather than a simple linear relationship. These patterns were then formally tested: five hypothesis tests confirmed statistically significant associations between survival and sex, class, fare, embarkation port, and cabin status, while also honestly reporting one negative result (age alone was not a significant predictor in a simple two-group comparison). Finally, two independent classification models — logistic regression and a decision tree — were built, cross-validated, and compared, both converging on sex and class as the dominant predictors and achieving approximately 79-80% test-set accuracy with an AUC around 0.83."
  ),
  body(
    "The core finding that emerges across all four weeks is consistent and mutually reinforcing: survival on the Titanic was shaped predominantly by who a passenger was (sex, age) and what a passenger could afford (class, fare, cabin), far more than by chance. Beyond the historical case study, this project demonstrates a complete, reproducible data science workflow — one whose cleaning decisions, visualization choices, and modeling assumptions are all documented and justified, making every downstream number traceable back to an explicit, defensible decision."
  ),
  heading2("Key Metrics at a Glance"),
  simpleTable(
    ["Phase", "Headline Result"],
    [
      ["Data Cleaning", "891 rows, 12 -> 25 columns, 0% missing values remaining (from 77% Cabin / 20% Age missingness)"],
      ["Visualization", "13 charts across ggplot2, base R, and lattice; heatmap showed 96.8% vs. 13.5% survival gap (1st-class women vs. 3rd-class men)"],
      ["Hypothesis Testing", "4 of 5 tests statistically significant (p < 0.05); Sex showed the strongest association (chi-sq = 260.7)"],
      ["Predictive Modeling", "Logistic Regression: 79.1% test accuracy, AUC 0.835 | Decision Tree: 79.7% accuracy, AUC 0.819"],
    ],
    [2600, 6426]
  ),
  new Paragraph({ spacing: { after: 160 } }),
];

module.exports = { titlePage, executiveSummary, IMG };
