// The page numbers this court's rules fix, passed to lib/typst/nz/nz-doc.typ by every doc folder of the court.
// Each value cites its row in ../rules.md. NOT YET VERIFIED against the rule text (rules.md, "Status"):
// these are conservative values chosen so a document is unlikely to fall short of any plausible rule.
#let params = (
  paper: "a4",              // NZCA-FORM-001
  margin-left: 210mm / 4,   // NZCA-FORM-002: one-quarter of the page width (HCR r 5.5(1))
  margin-right: 25mm,       // NZCA-FORM-002
  margin-top: 25mm,         // NZCA-FORM-002
  margin-bottom: 25mm,      // NZCA-FORM-002
  size: 12pt,               // NZCA-FORM-003
  pitch: 20.7pt,            // NZCA-FORM-004: 1.5 line spacing (Word "1.5 lines" at 12 pt)
  footnote-size: 10pt,      // NZCA-FORM-003
  first-page-number: 1,     // NZCA-FORM-007: cover sheet unnumbered, then 1 (as HCR r 5.7; confirm)
)
