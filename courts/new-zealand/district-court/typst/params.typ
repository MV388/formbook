// The page numbers the District Court's rules fix, passed to lib/typst/nz/nz-doc.typ by every doc folder of the
// court. Each value cites its row in ../rules.md (District Courts Rules 2014, reprint as at 4 January 2017: an
// old version, to be re-checked against the current District Court Rules 2014).
#let params = (
  paper: "a4",              // NZDC-FORM-001: r 5.6(2)
  margin-left: 210mm / 4,   // NZDC-FORM-002: r 5.8(1), at least one-quarter of the width of the paper
  margin-right: 25mm,       // NZDC-FORM-002: no rule; convention
  margin-top: 25mm,         // NZDC-FORM-002: no rule; convention
  margin-bottom: 25mm,      // NZDC-FORM-002: no rule; convention
  size: 12pt,               // NZDC-FORM-003: no rule; convention
  pitch: 20.7pt,            // NZDC-FORM-004: no rule; 1.5 lines, convention
  footnote-size: 10pt,      // NZDC-FORM-003: no rule; convention
  first-page-number: 1,     // NZDC-FORM-007: r 5.10(2)-(3), cover sheet unnumbered, then 1
)
