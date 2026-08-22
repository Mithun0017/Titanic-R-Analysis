const fs = require("fs");
const {
  Document, Packer, Paragraph, TextRun, HeadingLevel, AlignmentType,
  Table, TableRow, TableCell, WidthType, ShadingType, BorderStyle,
  ImageRun, PageBreak, Header, Footer, PageNumber, NumberFormat,
  LevelFormat, convertInchesToTwip, VerticalAlign
} = require("docx");

// ---------- helper utilities ----------

const NAVY = "1F3864";
const ACCENT = "3B6FA0";
const LIGHTGRAY = "F2F2F2";
const CODEBG = "1E1E2E";
const CODEFG = "CDD6F4";

function heading1(text) {
  return new Paragraph({
    text,
    heading: HeadingLevel.HEADING_1,
    spacing: { before: 360, after: 180 },
  });
}
function heading2(text) {
  return new Paragraph({
    text,
    heading: HeadingLevel.HEADING_2,
    spacing: { before: 280, after: 140 },
  });
}
function heading3(text) {
  return new Paragraph({
    text,
    heading: HeadingLevel.HEADING_3,
    spacing: { before: 200, after: 100 },
  });
}
function body(text, opts = {}) {
  return new Paragraph({
    spacing: { after: 160, line: 276 },
    children: [new TextRun({ text, ...opts })],
  });
}
function bodyRuns(runs) {
  return new Paragraph({ spacing: { after: 160, line: 276 }, children: runs });
}
function bullet(text, level = 0) {
  return new Paragraph({
    text,
    bullet: { level },
    spacing: { after: 80 },
  });
}
function caption(text) {
  return new Paragraph({
    alignment: AlignmentType.CENTER,
    spacing: { after: 240 },
    children: [new TextRun({ text, italics: true, size: 20, color: "555555" })],
  });
}
function imageParagraph(path, width, height, captionText) {
  const buf = fs.readFileSync(path);
  const paras = [
    new Paragraph({
      alignment: AlignmentType.CENTER,
      spacing: { before: 120, after: 60 },
      children: [
        new ImageRun({
          data: buf,
          transformation: { width, height },
          type: "png",
        }),
      ],
    }),
  ];
  if (captionText) paras.push(caption(captionText));
  return paras;
}

function codeBlock(lines) {
  // lines: array of strings
  return new Table({
    width: { size: 100, type: WidthType.PERCENTAGE },
    borders: {
      top: { style: BorderStyle.SINGLE, size: 4, color: "0D0D14" },
      bottom: { style: BorderStyle.SINGLE, size: 4, color: "0D0D14" },
      left: { style: BorderStyle.SINGLE, size: 4, color: "0D0D14" },
      right: { style: BorderStyle.SINGLE, size: 4, color: "0D0D14" },
    },
    rows: [
      new TableRow({
        children: [
          new TableCell({
            shading: { type: ShadingType.CLEAR, fill: CODEBG },
            margins: { top: 160, bottom: 160, left: 200, right: 200 },
            children: lines.map(
              (l) =>
                new Paragraph({
                  spacing: { after: 20 },
                  children: [
                    new TextRun({
                      text: l.length ? l : " ",
                      font: "Consolas",
                      size: 19,
                      color: CODEFG,
                    }),
                  ],
                })
            ),
          }),
        ],
      }),
    ],
  });
}

function simpleTable(headerRow, dataRows, colWidths) {
  const totalWidth = 9026; // twips, ~6.27in usable on A4 with 1in margins approx
  const widths = colWidths || headerRow.map(() => Math.floor(totalWidth / headerRow.length));
  const mkCell = (text, isHeader) =>
    new TableCell({
      width: { size: widths[0], type: WidthType.DXA },
      shading: isHeader ? { type: ShadingType.CLEAR, fill: NAVY } : undefined,
      verticalAlign: VerticalAlign.CENTER,
      margins: { top: 80, bottom: 80, left: 120, right: 120 },
      children: [
        new Paragraph({
          children: [
            new TextRun({
              text: String(text),
              bold: isHeader,
              color: isHeader ? "FFFFFF" : "222222",
              size: 20,
            }),
          ],
        }),
      ],
    });

  const rows = [];
  rows.push(
    new TableRow({
      tableHeader: true,
      children: headerRow.map((h, i) =>
        new TableCell({
          width: { size: widths[i], type: WidthType.DXA },
          shading: { type: ShadingType.CLEAR, fill: NAVY },
          verticalAlign: VerticalAlign.CENTER,
          margins: { top: 80, bottom: 80, left: 120, right: 120 },
          children: [
            new Paragraph({
              children: [new TextRun({ text: String(h), bold: true, color: "FFFFFF", size: 20 })],
            }),
          ],
        })
      ),
    })
  );
  dataRows.forEach((r, ri) => {
    rows.push(
      new TableRow({
        children: r.map(
          (c, i) =>
            new TableCell({
              width: { size: widths[i], type: WidthType.DXA },
              shading: { type: ShadingType.CLEAR, fill: ri % 2 === 0 ? "FFFFFF" : LIGHTGRAY },
              verticalAlign: VerticalAlign.CENTER,
              margins: { top: 70, bottom: 70, left: 120, right: 120 },
              children: [new Paragraph({ children: [new TextRun({ text: String(c), size: 20 })] })],
            })
        ),
      })
    );
  });

  return new Table({
    width: { size: totalWidth, type: WidthType.DXA },
    columnWidths: widths,
    rows,
  });
}

module.exports = {
  Document, Packer, Paragraph, TextRun, HeadingLevel, AlignmentType,
  Table, TableRow, TableCell, WidthType, ShadingType, BorderStyle,
  ImageRun, PageBreak, Header, Footer, PageNumber, NumberFormat, LevelFormat,
  convertInchesToTwip, VerticalAlign,
  NAVY, ACCENT, LIGHTGRAY, CODEBG, CODEFG,
  heading1, heading2, heading3, body, bodyRuns, bullet, caption,
  imageParagraph, codeBlock, simpleTable,
};
