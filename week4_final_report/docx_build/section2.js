const H = require("./build_doc.js");
const {
  Paragraph, heading1, heading2, heading3, body, bullet,
  imageParagraph, codeBlock, simpleTable,
} = H;

const IMG = (name) => `/home/claude/titanic_capstone/docx_build/${name}`;

const section2 = [
  heading1("3. Data Preparation and Cleaning"),
  body(
    "The raw dataset arrived with three columns containing missing values of very different severity — Cabin (77.1% missing), Age (19.9% missing), and Embarked (0.2% missing) — along with unaddressed outliers in Fare and Age, categorical variables in text form, and numeric variables on incomparable scales. This section summarizes how each issue was diagnosed and resolved; full step-by-step detail and code are in the Week 1 deliverable, with key excerpts reproduced here."
  ),

  heading2("3.1 Missing Value Diagnosis and Treatment"),
  ...imageParagraph(IMG("wk1_missing_values.png"), 420, 280, "Figure 1. Missing values by column in the raw dataset."),
  body("Each column's treatment was matched to how much data was missing and what the column represented, rather than applying one blanket strategy:"),
  simpleTable(
    ["Column", "Missing %", "Strategy Used", "Rationale"],
    [
      ["Embarked", "0.22%", "Mode imputation", "Only 2 rows affected — negligible bias from filling with the most common port"],
      ["Age", "19.87%", "Median imputation, grouped by Pclass x Sex", "Preserves real age variation across class/sex rather than flattening it with one global median"],
      ["Cabin", "77.10%", "Converted to binary HasCabin indicator + Deck letter", "Too sparse to impute values directly, but the missingness pattern itself was informative (correlated with class/wealth)"],
    ],
    [1600, 1400, 2800, 3226]
  ),
  new Paragraph({ spacing: { after: 160 } }),
  ...imageParagraph(IMG("wk1_shot_cleaning.png"), 500, 261, "Figure 2. R console output confirming the missing-value handling steps for Embarked, Age, and Cabin."),
  codeBlock([
    "age_lookup <- titanic %>% group_by(Pclass, Sex) %>%",
    "  summarise(median_age = median(Age, na.rm = TRUE))",
    "titanic <- titanic %>% left_join(age_lookup, by = c(\"Pclass\",\"Sex\")) %>%",
    "  mutate(Age = ifelse(is.na(Age), median_age, Age))",
    "titanic$HasCabin <- ifelse(is.na(titanic$Cabin), 0, 1)",
  ]),

  heading2("3.2 Outlier Treatment"),
  ...imageParagraph(IMG("wk1_outliers.png"), 520, 260, "Figure 3. Boxplots showing Fare before and after capping, and Age post-imputation."),
  body(
    "Using the IQR rule (values beyond Q1 - 1.5*IQR or Q3 + 1.5*IQR), Fare showed 116 outliers (13.0% of records) driven by a small number of very expensive first-class tickets, while Age showed only 33 (3.7%). Rather than deleting these rows — which would have disproportionately removed first-class passengers and biased the dataset — extreme Fare values were winsorized (capped at the IQR upper bound of 65.63), preserving sample size while preventing a handful of extreme values from distorting later summary statistics and models. Age outliers were left untouched, since they represented plausible ages rather than data errors."
  ),

  heading2("3.3 Normalization and Encoding"),
  body(
    "Age and the capped Fare were each normalized two ways — min-max scaling (0 to 1) and z-score standardization — to support different downstream modeling needs. Categorical variables were encoded for numeric use: Sex was binary-encoded, Embarked was one-hot encoded into three dummy columns, and Pclass was retained as both its original ordinal integer and a labeled ordered factor for readable charts and tables."
  ),
  body(
    "By the end of Week 1, the dataset had grown from 12 to 25 columns (original fields plus derived, encoded, and normalized versions) with zero remaining missing values in any field used later for analysis or modeling — the foundation every subsequent week's charts, tests, and models were built on."
  ),

  heading2("3.4 A Correlation Preview"),
  body(
    "Before moving to dedicated visualization work, a first correlation matrix was computed across the cleaned numeric and encoded variables. This served as an early signal of which relationships Weeks 2 and 3 would need to investigate more deeply."
  ),
  ...imageParagraph(IMG("wk1_correlation.png"), 440, 391, "Figure 4. Correlation matrix of cleaned numeric and encoded variables. Sex_encoded (-0.54) and Pclass (-0.34) show the strongest linear association with Survived."),
];

module.exports = { section2 };
