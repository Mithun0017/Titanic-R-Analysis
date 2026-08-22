# Week 2 — Data Visualization and Insight Communication

## Scripts (run in order)
1. `01_overview.R` — reload the cleaned dataset from Week 1; derive `FamilySize`
2. `02_composition.R` — donut chart and grouped bar chart (ggplot2)
3. `03_distributions.R` — histogram and density plot (ggplot2)
4. `04_relationships.R` — scatter plot and boxplot (ggplot2)
5. `05_trends.R` — survival-rate line charts by age group and family size (ggplot2)
6. `06_heatmap.R` — survival-rate heatmap by class and sex (ggplot2)
7. `07_baseR.R` — mosaic plot and grouped barplot (base R graphics)
8. `08_lattice.R` — trellis scatter plot and box-and-whisker plot (lattice)

## Key files
- `plots/` — all 13 visualizations, numbered in the order they appear in the report
- `outputs/` — captured console output for each script

## Key results
- 13 charts across 3 R plotting systems (ggplot2, base R, lattice)
- Heatmap: 1st-class women survived at 96.8% vs. 13.5% for 3rd-class men
- Family-size line chart revealed survival peaking at family size 4, not
  increasing/decreasing monotonically
- Full narrative report: `../reports/Titanic_Visualization_Report.docx`
