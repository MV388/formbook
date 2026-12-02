// The page numbers this court's rules fix, passed to lib/typst/nz/nz-doc.typ by every doc folder of the court.
// Each value cites its row in ../rules.md. NOT YET VERIFIED against the rule text (rules.md, "Status"):
// these are conservative values chosen so a document is unlikely to fall short of any plausible rule.
#let params = (
  paper: "a4",              // NZHC-FORM-001
  margin-left: 45mm,        // NZHC-FORM-002 (binding margin)
  margin-right: 25mm,       // NZHC-FORM-002
  margin-top: 25mm,         // NZHC-FORM-002
  margin-bottom: 25mm,      // NZHC-FORM-002
  size: 12pt,               // NZHC-FORM-003
  pitch: 20.7pt,            // NZHC-FORM-004: 1.5 line spacing (Word "1.5 lines" at 12 pt)
  footnote-size: 10pt,      // NZHC-FORM-003
)
