const H = require("./build_doc.js");
const {
  Paragraph, heading1, heading2, body, bullet, simpleTable,
} = H;

const section1 = [
  heading1("1. Introduction"),
  heading2("1.1 Project Background"),
  body(
    "This project was carried out over four weeks as a progressive, hands-on data analysis exercise in R, with each week building directly on the deliverable before it: Week 1 cleaned and prepared a raw dataset, Week 2 turned that clean data into visual insight, Week 3 added statistical rigor and predictive modeling, and this final report (Week 4) integrates all three into a single, cohesive narrative suitable for a broad, non-specialist audience as well as a technical reviewer."
  ),
  body(
    "The same dataset was deliberately used throughout — the Titanic passenger dataset — rather than switching datasets each week. This continuity was a conscious methodological choice: it allows a reader to trace one consistent story from raw data to final prediction, and it lets each week's work meaningfully build on, and be checked against, the work before it (for example, Week 3's statistical tests could be checked against patterns Week 2's charts had already suggested)."
  ),
  heading2("1.2 Objectives"),
  bullet("Produce a fully cleaned, analysis-ready dataset from raw, imperfect source data, with every cleaning decision documented and justified."),
  bullet("Communicate the dataset's key patterns through a diverse, well-chosen set of visualizations aimed at both technical and non-technical audiences."),
  bullet("Formally test the statistical significance of the patterns observed, rather than treating visual trends as proof on their own."),
  bullet("Build, validate, and compare predictive models capable of classifying passenger survival from the cleaned features."),
  bullet("Synthesize all of the above into one coherent, professionally presented report that traces the full analytical journey and its practical implications."),
  heading2("1.3 Dataset Overview"),
  body(
    "The Titanic passenger dataset (891 records, 12 original columns, sourced from the Kaggle \"Titanic: Machine Learning from Disaster\" competition via a public GitHub mirror) was selected for its realistic complexity: a genuine mix of numeric, binary, and categorical variables; authentic, non-uniform missing data across three columns; and a well-defined binary outcome (Survived) suited to both hypothesis testing and classification modeling. Because Titanic survival patterns are independently documented in the historical record, this dataset offers a rare advantage for a learning-focused project — model findings can be sanity-checked against known history rather than accepted on faith."
  ),

  heading1("2. Methodology"),
  body(
    "The project followed a four-phase methodology, with each phase's output becoming the next phase's input. This structure mirrors a standard applied data science workflow and was chosen specifically so that later phases would surface whether earlier decisions (e.g. how missing values were imputed) held up under statistical and predictive scrutiny."
  ),
  simpleTable(
    ["Phase", "Focus", "Key R Tools"],
    [
      ["1. Data Preparation", "Diagnose and resolve missing values, outliers, scale, and categorical encoding", "dplyr, base R"],
      ["2. Visualization", "Communicate distributions, relationships, and trends to a general audience", "ggplot2, lattice, base R graphics"],
      ["3. Statistical Analysis & Modeling", "Formally test hypotheses; build and validate predictive classifiers", "car, lmtest, caret, pROC, rpart"],
      ["4. Integration & Reporting", "Synthesize findings into one coherent narrative with business/practical implications", "(this report)"],
    ],
    [2800, 3600, 2626]
  ),
  new Paragraph({ spacing: { after: 160 } }),
  body(
    "Throughout all four phases, every transformation and model was built with reproducibility in mind: scripts were version-controlled by step, random seeds were fixed before any sampling or model-fitting step, and every reported number in this document traces back to a specific, re-runnable R script (see the Appendix for a consolidated code reference)."
  ),
];

module.exports = { section1 };
