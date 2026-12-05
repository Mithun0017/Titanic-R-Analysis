# 📊 Week 2 — Data Visualization and Insight Communication

[![R](https://img.shields.io/badge/R-4.3.3-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![ggplot2](https://img.shields.io/badge/ggplot2-%E2%9C%93-1f6feb)]()
[![lattice](https://img.shields.io/badge/lattice-%E2%9C%93-1f6feb)]()
[![base R](https://img.shields.io/badge/base%20R%20graphics-%E2%9C%93-1f6feb)]()
[![Status](https://img.shields.io/badge/status-complete-2ea44f)]()

> 13 visualizations across 3 R plotting systems, built to communicate clear, honest insight to any audience — technical or not.

⬅️ [Back to main project README](../README.md)

---

## 🖼️ Gallery

<table>
<tr>
<td width="33%"><img src="plots/09_heatmap_class_sex.png" width="100%"><sub>🔥 Survival rate heatmap — class × sex</sub></td>
<td width="33%"><img src="plots/08_line_survival_by_family_size.png" width="100%"><sub>📈 Survival rate by family size</sub></td>
<td width="33%"><img src="plots/12_lattice_trellis_age_fare.png" width="100%"><sub>🔲 Lattice trellis — age vs. fare by class</sub></td>
</tr>
</table>

---

## 📜 Scripts (run in order)

| # | Script | What it produces |
|---|--------|-------------------|
| 1️⃣ | `01_overview.R` | Reload the cleaned dataset from Week 1; derive `FamilySize` |
| 2️⃣ | `02_composition.R` | 🍩 Donut chart and grouped bar chart (ggplot2) |
| 3️⃣ | `03_distributions.R` | 📊 Histogram and density plot (ggplot2) |
| 4️⃣ | `04_relationships.R` | 🔵 Scatter plot and boxplot (ggplot2) |
| 5️⃣ | `05_trends.R` | 📈 Survival-rate line charts by age group and family size (ggplot2) |
| 6️⃣ | `06_heatmap.R` | 🔥 Survival-rate heatmap by class and sex (ggplot2) |
| 7️⃣ | `07_baseR.R` | 🧱 Mosaic plot and grouped barplot (base R graphics) |
| 8️⃣ | `08_lattice.R` | 🔲 Trellis scatter plot and box-and-whisker plot (lattice) |

## 📁 Key files

| Path | Description |
|------|--------------|
| `plots/` | 🖼️ All 13 visualizations, numbered in the order they appear in the report |
| `outputs/` | 🖨️ Captured console output for each script |

---

## 🔑 Key Results

- 🎨 13 charts spanning **3 R plotting systems** — ggplot2, base R, and lattice
- 🔥 **Heatmap:** 1st-class women survived at **96.8%** vs. **13.5%** for 3rd-class men
- 📈 **Family-size line chart** revealed survival peaking at family size 4 — not a simple monotonic trend
- ⚓ Embarkation port carried a hidden class signal (Queenstown ≈ almost entirely 3rd class)

📄 **Full narrative report:** [`../reports/Titanic_Visualization_Report.docx`](../reports/Titanic_Visualization_Report.docx)

---

## 👤 Author

**Mithun** · [GitHub](https://github.com/Mithun0017) · [LinkedIn](https://linkedin.com/in/Mithun0017) · [Email](mailto:mithun200617@gmail.com)
