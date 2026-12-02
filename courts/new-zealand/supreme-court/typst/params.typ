// The page numbers the Supreme Court's rules fix, passed to lib/typst/nz/nz-doc.typ by every doc folder of the
// court. Each value cites its row in ../rules.md (Supreme Court Rules 2004, version as at 14 September 2026).
#let params = (
  paper: "a4",              // NZSC-FORM-001: no rule for documents other than the case on appeal (r 35(2)); convention
  margin-left: 210mm / 4,   // NZSC-FORM-002: r 8(3), at least one quarter of the width of the paper, on the left
  margin-right: 25mm,       // NZSC-FORM-002: no rule; convention
  margin-top: 25mm,         // NZSC-FORM-002: no rule; convention
  margin-bottom: 25mm,      // NZSC-FORM-002: no rule; convention
  // NZSC-FORM-003: r 8(2), every document in legible type of not less than 12 point with not less than 1.5 line
  // spacing; read as every line of it: footnotes, quotations, headings, the cover sheet and closing blocks too.
  size: 12pt,
  pitch: 20.7pt,
  single-pitch: 20.7pt,
  footnote-size: 12pt,
  footnote-pitch: 20.7pt,
  foot-size: 12pt,
  foot-pitch: 20.7pt,
  first-page-number: 1,     // NZSC-FORM-007: no rule; convention (cover unnumbered, then 1)
)
