const fs = require("fs");
const H = require("./build_doc.js");
const {
  Document, Packer, Paragraph, TextRun, HeadingLevel, AlignmentType,
  Header, Footer, PageNumber, convertInchesToTwip,
} = H;

const { titlePage, executiveSummary } = require("./main.js");
const { section1 } = require("./section1.js");
const { section2 } = require("./section2.js");
const { section3 } = require("./section3.js");
const { section4 } = require("./section4.js");
const { section5 } = require("./section5.js");
const { section6 } = require("./section6.js");
const { appendix } = require("./appendix.js");

const doc = new Document({
  creator: "Mithun",
  title: "Comprehensive Data Analysis Reporting and Presentation — Titanic Dataset",
  description: "Week 4 Task: Comprehensive Data Analysis Reporting and Presentation (Final Consolidated Report)",
  styles: {
    default: {
      document: {
        run: { font: "Calibri", size: 22, color: "222222" },
      },
      heading1: {
        run: { font: "Calibri", size: 32, bold: true, color: "1F3864" },
        paragraph: { spacing: { before: 360, after: 180 } },
      },
      heading2: {
        run: { font: "Calibri", size: 26, bold: true, color: "3B6FA0" },
        paragraph: { spacing: { before: 280, after: 140 } },
      },
      heading3: {
        run: { font: "Calibri", size: 23, bold: true, color: "444444" },
        paragraph: { spacing: { before: 200, after: 100 } },
      },
    },
  },
  sections: [
    {
      properties: {
        page: {
          size: { width: 11906, height: 16838 }, // A4
          margin: {
            top: convertInchesToTwip(0.9),
            bottom: convertInchesToTwip(0.9),
            left: convertInchesToTwip(0.9),
            right: convertInchesToTwip(0.9),
          },
        },
      },
      headers: {
        default: new Header({
          children: [
            new Paragraph({
              alignment: AlignmentType.RIGHT,
              children: [
                new TextRun({
                  text: "Comprehensive Data Analysis Report — Titanic Dataset",
                  size: 16,
                  color: "888888",
                  italics: true,
                }),
              ],
            }),
          ],
        }),
      },
      footers: {
        default: new Footer({
          children: [
            new Paragraph({
              alignment: AlignmentType.CENTER,
              children: [
                new TextRun({ text: "Page ", size: 18, color: "888888" }),
                new TextRun({ children: [PageNumber.CURRENT], size: 18, color: "888888" }),
                new TextRun({ text: " of ", size: 18, color: "888888" }),
                new TextRun({ children: [PageNumber.TOTAL_PAGES], size: 18, color: "888888" }),
              ],
            }),
          ],
        }),
      },
      children: [
        ...titlePage,
        ...executiveSummary,
        ...section1,
        ...section2,
        ...section3,
        ...section4,
        ...section5,
        ...section6,
        ...appendix,
      ],
    },
  ],
});

Packer.toBuffer(doc).then((buffer) => {
  fs.writeFileSync("/home/claude/titanic_capstone/docx_build/Titanic_Comprehensive_Final_Report.docx", buffer);
  console.log("Document written successfully.");
});
