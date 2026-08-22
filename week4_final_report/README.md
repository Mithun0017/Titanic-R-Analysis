# Week 4 — Comprehensive Data Analysis Reporting and Presentation

This folder contains the build source for the final consolidated report, which
integrates Weeks 1-3 into a single narrative (Introduction, Methodology, Data
Preparation, Visualization, Statistical Analysis & Modeling, Discussion, and
Conclusion).

## `docx_build/`
Node.js scripts (using the [`docx`](https://www.npmjs.com/package/docx) package)
that assemble the final Word report:

- `build_doc.js` — shared helper functions (headings, tables, code blocks, images)
- `main.js` — title page and executive summary
- `section1.js` — Introduction & Methodology
- `section2.js` — Data Preparation (Week 1 synthesis)
- `section3.js` — Visualization (Week 2 synthesis)
- `section4.js` — Statistical Analysis & Modeling (Week 3 synthesis)
- `section5.js` — Discussion
- `section6.js` — Conclusion
- `appendix.js` — consolidated code reference index
- `assemble.js` — combines all sections and writes the final `.docx`
- `wk1_*.png`, `wk2_*.png`, `wk3_*.png` — curated figures pulled in from each week

To rebuild the report: `node assemble.js` (requires Node.js and `npm install docx`).

## Output
The finished report is in `../reports/Titanic_Comprehensive_Final_Report.docx`.
