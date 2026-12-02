# Court of Appeal of New Zealand: rules

Alias `nzca`. Scope: documents filed in civil appeals, set by the templates in this folder.

Verified against the Court of Appeal (Civil) Rules 2005 (SR 2005/69), version as at 1 September 2024, on 2026-12-02.
Re-check cadence: when the Rules Committee amends the Court of Appeal (Civil) Rules, and at least annually (next routine review by 2027-12-02). The version read is dated 1 September 2024: check legislation.govt.nz for a later one.

Checked against the rule text: every row citing **CAR** below. Not yet read: the President's practice note about
electronic format (r 10A) and the Court of Appeal's other practice notes; rows that depend on them say so.

## Sources

| Tag | Source | URL |
|---|---|---|
| CAR | Court of Appeal (Civil) Rules 2005 (SR 2005/69), version as at 1 September 2024 (Parliamentary Counsel Office PDF): r 9 (heading, point size, margin), r 10A (electronic format), r 30 and Schedule 1 form 2 (notice of appeal), r 40E (written synopsis of argument), r 42 (bundle of authorities), r 42A (issues) | https://www.legislation.govt.nz/secondary-legislation/pco-drafted/2005/69/en/2024-09-01.pdf |
| PN | Court of Appeal practice notes, including the electronic format practice note under r 10A. Not yet read. | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/ |

Kinds: **M** = mandated by a rule. **C** = convention (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility (content the filer supplies).

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZCA-FORM-001 | Paper size: the rules require A4 only for the case on appeal; the template uses A4 for every document. | CAR r 40(3) (case on appeal) | C |
| NZCA-FORM-002 | Every page has a margin of at least one quarter of the width of the paper, on the left. Template: 52.5 mm left; right, top and bottom 25 mm (no rule). | CAR r 9(3) | M (left); C (others) |
| NZCA-FORM-003 | Every document in legible type of not less than 12 point. Template: 12 pt Liberation Serif throughout, footnotes and the cover sheet's details included. No typeface is named. | CAR r 9(2) | M |
| NZCA-FORM-004 | Line spacing: a synopsis of argument is in 1.5 line spacing (`synopsis-of-argument` sets every line at 1.5, footnotes and quotations included). No rule for other documents; the template uses 1.5 in the body. | CAR r 40E(3)(b) | M (synopsis); C (others) |
| NZCA-FORM-005 | Printed on 1 side of every page (authorities and the case on appeal may be double-sided). | CAR r 9(4) | M |
| NZCA-FORM-006 | Paragraphs numbered consecutively; pages numbered from 1 after an unnumbered first page. No rule; the template does both. | none | C |
| NZCA-FORM-007 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |
| NZCA-FORM-008 | Electronic filing follows the President's practice note about electronic format. Not yet read. | CAR r 10A; PN | M (unverified) |

### Heading

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZCA-HEAD-001 | The first page of each document has a heading comprising "In the Court of Appeal of New Zealand" and, in te reo Māori, "I te Kōti Pīra o Aotearoa"; the name of each appellant followed by "Appellant"; the name of each respondent followed by "Respondent". Template: the court name in capitals, the file number at the top right, BETWEEN / AND with the description under each name. | CAR r 9(1) | M |

### Contents by document type

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZCA-CONT-001 | Notice of appeal: in form 2 of Schedule 1 or a form to similar effect; signed by the appellant or the appellant's lawyer; identifying any part of the decision appealed against; with the appellant's address for service. Folder `notice-of-appeal`; the sample carries the form's words. | CAR rr 30, 31(4), form 2 | M |
| NZCA-CONT-002 | Written synopsis of argument: not longer than 25 pages including appendices without a Judge's prior leave (the Registrar must reject a longer one); 1.5 line spacing; complying with r 9 and any practice note; accompanied by a chronology of key dates if appropriate. Folder `synopsis-of-argument`; `eval.yaml` sets `page_limit: 25`, the cover sheet counted. | CAR r 40E | M |
| NZCA-CONT-003 | Bundle of authorities of only the essential authorities, official reports where available; filed with the synopsis. Not a template. | CAR r 42 | A |
| NZCA-CONT-004 | Agreed (or each party's) list of issues, 5 working days before the hearing. Not a template. | CAR r 42A | A |
| NZCA-CONT-005 | A certificate that submissions are suitable for publication: not in the rules. The template prints one only if `certificate:` is given; whether a practice note asks for one is not yet checked. | PN (not read) | C |

## Not implemented

- No real filed example is in any `usage/` folder yet, so `DEF-COVER-002` compares nothing. Every `INPUT-*-2.md` is fictional.
- Applications for leave to appeal (Part 2) and interlocutory applications (Part 2A) have no template.
- LaTeX and DOCX engines: not built.
