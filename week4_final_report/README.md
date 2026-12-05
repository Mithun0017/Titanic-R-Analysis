# 📝 Week 4 — Comprehensive Data Analysis Reporting and Presentation

[![Node.js](https://img.shields.io/badge/Node.js-docx-339933?logo=node.js&logoColor=white)](https://www.npmjs.com/package/docx)
[![Status](https://img.shields.io/badge/status-complete-2ea44f)]()

> The capstone: synthesizing Weeks 1–3 into one cohesive, professionally formatted final report — not just a copy-paste, but a narrative that traces how each week's decisions shaped the next.

⬅️ [Back to main project README](../README.md)

---

## 🧩 What This Folder Contains

This folder holds the **build source** for the final consolidated report, which integrates Weeks 1–3 into a single narrative:

`Introduction → Methodology → Data Preparation → Visualization → Statistical Analysis & Modeling → Discussion → Conclusion`

---

## 📜 `docx_build/` — Report Assembly Scripts

Node.js scripts (using the [`docx`](https://www.npmjs.com/package/docx) package) that programmatically assemble the final Word report:

| File | Role |
|------|------|
| `build_doc.js` | 🧱 Shared helper functions (headings, tables, code blocks, images) |
| `main.js` | 🏠 Title page and executive summary |
| `section1.js` | 📖 Introduction & Methodology |
| `section2.js` | 🧹 Data Preparation *(Week 1 synthesis)* |
| `section3.js` | 📊 Visualization *(Week 2 synthesis)* |
| `section4.js` | 🧪 Statistical Analysis & Modeling *(Week 3 synthesis)* |
| `section5.js` | 💬 Discussion |
| `section6.js` | ✅ Conclusion |
| `appendix.js` | 🔗 Consolidated code reference index |
| `assemble.js` | 🏗️ Combines all sections and writes the final `.docx` |
| `wk1_*.png`, `wk2_*.png`, `wk3_*.png` | 🖼️ Curated figures pulled in from each week |

### ▶️ To rebuild the report

```bash
cd docx_build
npm install docx
node assemble.js
```

---

## 📄 Output

The finished report lives in:

**[`../reports/Titanic_Comprehensive_Final_Report.docx`](../reports/Titanic_Comprehensive_Final_Report.docx)** ⭐

---

## 👤 Author

**Mithun** · [GitHub](https://github.com/Mithun0017) · [LinkedIn](https://linkedin.com/in/Mithun0017) · [Email](mailto:mithun200617@gmail.com)
