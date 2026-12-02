// The page numbers the Court of Appeal's rules fix, passed to lib/typst/nz/nz-doc.typ by every doc folder of the
// court. Each value cites its row in ../rules.md (Court of Appeal (Civil) Rules 2005, version as at 1 September 2024).
#let params = (
  paper: "a4",              // NZCA-FORM-001: no rule for documents other than the case on appeal (r 40(3)); convention
  margin-left: 210mm / 4,   // NZCA-FORM-002: r 9(3), at least one quarter of the width of the paper, on the left
  margin-right: 25mm,       // NZCA-FORM-002: no rule; convention
  margin-top: 25mm,         // NZCA-FORM-002: no rule; convention
  margin-bottom: 25mm,      // NZCA-FORM-002: no rule; convention
  size: 12pt,               // NZCA-FORM-003: r 9(2), legible type of not less than 12 point, in every document:
  footnote-size: 12pt,      //   so footnotes and the cover sheet's details are 12 pt too
  foot-size: 12pt,
  foot-pitch: 13.8pt,
  pitch: 20.7pt,            // NZCA-FORM-004: 1.5 lines (r 40E(3)(b) for a synopsis); convention elsewhere
  first-page-number: 1,     // NZCA-FORM-007: no rule; convention (cover unnumbered, then 1)
)
