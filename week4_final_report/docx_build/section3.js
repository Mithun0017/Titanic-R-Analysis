const H = require("./build_doc.js");
const {
  Paragraph, heading1, heading2, heading3, body, bullet,
  imageParagraph, codeBlock, simpleTable,
} = H;

const IMG = (name) => `/home/claude/titanic_capstone/docx_build/${name}`;

const section3 = [
  heading1("4. Visualization and Insight Communication"),
  body(
    "With a clean dataset in hand, Week 2 focused on translating it into visual insight for a general audience. Thirteen charts were built across three R plotting systems — ggplot2, base R graphics, and lattice — deliberately chosen to demonstrate that clear communication does not depend on any single tool, and that the right chart type depends on the question being asked. This section highlights the four most consequential visualizations; the full set, with individual R code and narrative for each, is in the Week 2 deliverable."
  ),

  heading2("4.1 Composition: Survival by Class and Sex"),
  ...imageParagraph(IMG("wk2_grouped_bar.png"), 500, 295, "Figure 5. Passenger counts by class and survival outcome, split into female and male panels."),
  codeBlock([
    "ggplot(grp_df, aes(x = Pclass_label, y = n, fill = Survived_label)) +",
    "  geom_bar(stat = \"identity\", position = position_dodge(width = 0.75)) +",
    "  facet_wrap(~ Sex)",
  ]),
  body(
    "This single chart communicates the project's central finding more immediately than any statistic alone: among women, survival (green) dominates in every class; among men, the pattern reverses almost completely, and the gap widens sharply in 3rd class. A reader needs no statistical background to see the story here."
  ),

  heading2("4.2 A Combined View: Survival Rate Heatmap"),
  ...imageParagraph(IMG("wk2_heatmap.png"), 400, 289, "Figure 6. Survival rate heatmap by class and sex — green indicates high survival, red indicates low survival."),
  body(
    "The heatmap condenses the two strongest survival factors into a single glanceable grid: 1st-class women survived at 96.8%, while 3rd-class men survived at only 13.5% — a roughly sevenfold gap driven by the combination of class and sex rather than either factor alone. This chart later directly motivated including an interaction check between Pclass and Sex as a suggested extension in the Week 3 modeling discussion."
  ),

  heading2("4.3 An Unexpected Trend: Survival by Family Size"),
  ...imageParagraph(IMG("wk2_family_line.png"), 480, 288, "Figure 7. Survival rate across family size, with bubble size showing the number of passengers at each point."),
  body(
    "This chart surfaced the most genuinely surprising pattern in the project: survival did not simply improve or worsen monotonically with family size. It rose from 30% (traveling alone) to a peak of 72% at a family size of 4, then collapsed sharply for families of 5 or more. Because this kind of non-linear \"sweet spot\" is easy to miss in a summary table, it stands as a clear example of why visualization is a necessary complement to — not a replacement for — statistical testing."
  ),

  heading2("4.4 Demonstrating Range: A Lattice Trellis Plot"),
  ...imageParagraph(IMG("wk2_lattice.png"), 500, 227, "Figure 8. A lattice trellis plot showing Age vs. Fare, automatically split into one panel per class."),
  body(
    "Alongside ggplot2, base R's mosaicplot() and barplot() and the lattice package's automatically paneled xyplot() and bwplot() were used to demonstrate breadth across R's three major visualization systems. The lattice trellis plot above reproduces the same age-fare-survival relationship as an equivalent ggplot2 facet plot, built instead with a single conditioning formula — useful when quick, boilerplate-free multi-panel comparisons are needed."
  ),

  heading2("4.5 What Week 2 Established"),
  bullet("Sex and class are the dominant, compounding drivers of survival — visually obvious well before any formal test was run."),
  bullet("Family size has a non-linear relationship with survival, peaking at a moderate size rather than increasing or decreasing steadily."),
  bullet("Embarkation port carries a hidden class signal (Queenstown was almost entirely 3rd class), a pattern with no obvious causal story but a clear empirical one."),
  body(
    "These visual patterns became the specific, testable claims that Week 3's hypothesis tests and predictive models were built to formally verify — the two weeks were not run independently, but designed as sequential steps of one investigation."
  ),
];

module.exports = { section3 };
