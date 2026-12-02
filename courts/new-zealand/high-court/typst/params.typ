// The page numbers the High Court's rules fix, passed to lib/typst/nz/nz-doc.typ by every doc folder of the
// court. Each value cites its row in ../rules.md (High Court Rules 2016, version as at 4 September 2026).
#let params = (
  paper: "a4",              // NZHC-FORM-001: HCR r 5.3(2)
  margin-left: 210mm / 4,   // NZHC-FORM-002: HCR r 5.5(1), at least one-quarter of the width of the paper
  margin-right: 25mm,       // NZHC-FORM-002: no rule; convention
  margin-top: 25mm,         // NZHC-FORM-002: no rule; convention
  margin-bottom: 25mm,      // NZHC-FORM-002: no rule; convention
  size: 12pt,               // NZHC-FORM-003: no rule; convention
  pitch: 20.7pt,            // NZHC-FORM-004: no rule; 1.5 lines (Word "1.5 lines" at 12 pt), convention
  footnote-size: 10pt,      // NZHC-FORM-003: no rule; convention
  first-page-number: 1,     // NZHC-FORM-007: HCR r 5.7(2)-(3), cover sheet unnumbered, then 1
)
