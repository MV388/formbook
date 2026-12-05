# Supreme Court of New Zealand: rules

Alias `nzsc`. Scope: documents filed in civil appeals and leave applications, set by the templates in this folder.

Verified against the Supreme Court Rules 2004 (SR 2004/199), version as at 14 September 2026, on 2026-12-02.
Verified against the Supreme Court Submissions Practice Note 2023, the Supreme Court Civil Electronic Document Practice Note 2020 and the Senior Courts Civil Electronic Document Protocol 2019 on 2026-12-05.
Re-check cadence: when the Rules Committee amends the Supreme Court Rules, and at least annually (next routine review by 2027-12-02).

Checked against the rule text: every row citing **SCR**, **SCSPN**, **SCEPN** or **PROT** below.

## Sources

| Tag | Source | URL |
|---|---|---|
| SCR | Supreme Court Rules 2004 (SR 2004/199), version as at 14 September 2026 (Parliamentary Counsel Office PDF): r 8 (heading, point size, margin), r 10A (electronic format), rr 12, 15 and Schedule 1 form 1 (application for leave, civil), r 20 (written submissions on leave application), r 36 (written submissions on appeals), r 36A (outline of oral argument) | https://www.legislation.govt.nz/secondary-legislation/pco-drafted/2004/199/en/2026-09-14.pdf |
| SCA | Senior Courts Act 2016, s 74 (criteria for leave), as set out in the note to SCR form 1 | https://www.legislation.govt.nz/ |
| SCSPN | Supreme Court Submissions Practice Note 2023 (issued 5 July 2023, in effect 17 July 2023): publication of submissions, chronologies and outlines; the certificate of suitability for publication (paras 6, 7, 9) | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/practice-notes/supreme-court-submissions-practice-note |
| SCEPN | Supreme Court Civil Electronic Document Practice Note 2020 (issued 23 October 2020, in effect 2 November 2020), the practice note about electronic format under r 10A | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/practice-notes/supreme-court-civil-electronic-document-practice-note |
| PROT | Senior Courts Civil Electronic Document Protocol 2019 (version 2), with which SCEPN is read: searchable PDF, file names, cross-references to the casebook (para 10) | https://www.courtsofnz.govt.nz/assets/6-Going-to-Court/practice-directions/practice-notes/all-benches/Senior-Courts-Civil-Electronic-Document-Protocol-2019-v2.pdf |

Kinds: **M** = mandated by a rule (or, where a practice note is cited, by that practice note). **C** = convention (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility (content the filer supplies).

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZSC-FORM-001 | Paper size: the rules require A4 only for the case on appeal; the template uses A4 for every document. | SCR r 35(2) (case on appeal) | C |
| NZSC-FORM-002 | Every page has a margin of at least one quarter of the width of the paper, on the left (on the right of a reverse-side page). Template: 52.5 mm left, one side only; right, top and bottom 25 mm (no rule). | SCR r 8(3) | M (left); C (others) |
| NZSC-FORM-003 | Every document in legible type of not less than 12 point with not less than 1.5 line spacing. The template reads this as every line: body, footnotes (and the space between them), quotations, headings, tables, the cover sheet and closing blocks are all 12 pt at 1.5 lines (`typst/params.typ`). No typeface is named; Liberation Serif. | SCR r 8(2) | M |
| NZSC-FORM-004 | Paragraphs numbered consecutively; pages numbered from 1 after an unnumbered first page. No rule; the template does both. | none | C |
| NZSC-FORM-005 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |
| NZSC-FORM-006 | Documents filed electronically follow the practice note about electronic format (SCEPN) and the protocol it is read with (PROT): see NZSC-CONT-006 and 007. | SCR r 10A; SCEPN; PROT | M |

### Heading

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZSC-HEAD-001 | The first page of each document has a heading comprising "In the Supreme Court of New Zealand" and, in te reo Māori, "I Te Kōti Mana Nui o Aotearoa" (as in form 1); the name of each applicant or appellant followed by "Applicant" or "Appellant"; the name of each respondent followed by "Respondent". Template: the court name in capitals, the file number at the top right, BETWEEN / AND with the description under each name. | SCR r 8(1), form 1 | M |

### Contents by document type

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZSC-CONT-001 | Application for leave to bring a civil appeal: in form 1 (or form 2 or 3A as applicable) or a form to the same effect, addressed to the Registrar; identifying the decision (case name, court, number, date) and any part appealed against; stating the specific grounds, why leave should be given by reference to s 74 of the Senior Courts Act 2016, and the judgment sought; dated and signed; with an address for service. Folder `application-for-leave`; the sample follows form 1 in the third person. | SCR rr 12, 15, form 1 | M |
| NZSC-CONT-002 | Written submissions on a leave application: not more than 10 pages, setting out a narrative of the relevant facts, the points of law, the decision appealed against and why leave should be given under s 74; with counsel's preferred hearing dates if leave is given. Folder `submissions-on-leave`; `eval.yaml` sets `page_limit: 10`, the cover sheet counted. | SCR r 20 | M |
| NZSC-CONT-003 | Written submissions on an appeal: a document with a table of contents setting out a summary of the argument, a narrative of facts, the submissions and the relief sought (and any costs order); not more than 30 pages excluding the table of contents; accompanied by a list of authorities and a chronology. Folder `submissions`: `toc: true` generates the table of contents; `eval.yaml` sets `page_limit: 31` (30 plus a 1-page table). | SCR r 36 | M |
| NZSC-CONT-004 | Outline of oral argument: not more than 3 pages, complying with r 8(2) and (3). No template. | SCR r 36A | A |
| NZSC-CONT-005 | Submissions, chronologies and outlines for an appeal hearing (published online by the Court) contain no suppressed information and carry a certificate from counsel that, having made appropriate inquiries, to the best of their knowledge the document is suitable for publication; where needed, a supplementary unpublished submission or a redacted version is filed too. Not for leave applications unless the Court directs (para 10). Template: `submissions` refuses to render without `certificate:` (`require-certificate`), printed boxed on the cover; `certificate: false` only where the Court has directed otherwise (para 9). | SCSPN paras 4, 6, 7, 9 | M |
| NZSC-CONT-006 | Submissions and chronology for a civil appeal are filed electronically (searchable PDF) with the electronic case on appeal and bundle of authorities, unless a judge directs otherwise; they may be filed and served by email; submissions on a leave application may be filed electronically and need not be hyperlinked. The template's PDF is text, so searchable. | SCEPN paras 4, 7(3) | M |
| NZSC-CONT-007 | Cross-references in submissions and the chronology to documents in the electronic casebook are written in double square brackets, such as [[301.0158]], and hyperlinked to the document (relative links, pinpoint where applicable). The template prints the reference as written; it does not create the hyperlink (add it in a PDF editor). | PROT para 10.2 | M (template: text only) |

## Not implemented

- No real filed example is in any `usage/` folder yet, so `DEF-COVER-002` compares nothing. Every `INPUT-*-2.md` is fictional.
- Forms 2 and 3A (criminal and other leave applications) have no sample.
- LaTeX and DOCX engines: not built.
