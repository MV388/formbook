# Court of Appeal of New Zealand: rules

Alias `nzca`. Scope: documents filed by counsel or a solicitor in civil proceedings, set by the templates in this folder.

## Status: NOT VERIFIED

**No requirement below has been checked against the rule text yet.** The session that wrote these templates
could not open legislation.govt.nz or courtsofnz.govt.nz (its network policy blocked them), so every row
records what the template does and where the rule is expected to be, not what the rule says. Rule numbers
marked "(confirm)" are expected locations, not citations. Before anyone files with these templates:

1. open each source below and confirm or correct each row (rule number, wording, number);
2. change the numbers in `typst/params.typ` and `eval.yaml` to match, re-render and re-run `fb check`;
3. add the line `Verified against <sources> on YYYY-MM-DD` (docs/RULES-RESEARCH.md). Until it is there,
   `fb lint rules` reports this file as undated, which is correct.

Re-check cadence: when the Rules Committee publishes an amendment, and at least annually.

## Sources

Where the requirements are expected to be found. Not yet opened from this environment.

| Tag | Source | URL |
|---|---|---|
| CAR | Court of Appeal (Civil) Rules 2005 (format of documents, notice of appeal, case on appeal, submissions) | https://www.legislation.govt.nz/regulation/public/2005/0102/latest/whole.html |
| PN | Court of Appeal practice notes (Courts of New Zealand) | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/ |

Kinds: **M** = expected to be mandated by a rule (to confirm). **C** = convention of New Zealand practice (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility.

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZCA-FORM-001 | A4 paper (210 x 297 mm; pdfinfo 595.276 x 841.89 pt). Template: `paper: "a4"`. | Rules on the form of documents (confirm) | M |
| NZCA-FORM-002 | Margins. Template: left 52.5 mm, one-quarter of the page width, which the High Court Rules 2016 r 5.5 require in the High Court; right, top and bottom 25 mm. Confirm this court's rule. | Rules on the form of documents (confirm) | M |
| NZCA-FORM-003 | Type: body 12 pt, footnotes 10 pt, Liberation Serif (Times New Roman metrics). Confirm the minimum size and whether a face is named. | Rules or practice note (confirm) | M |
| NZCA-FORM-004 | Line spacing: 1.5 lines in the body (20.7 pt at 12 pt); quotations, headings, the first page and closing blocks single-spaced. Confirm. | Rules or practice note (confirm) | M |
| NZCA-FORM-005 | Paragraphs numbered consecutively through the document (1., 2., 3.; sub-paragraphs (a), (i), (A)), so each can be cited as [n]. | Rules for pleadings and affidavits (confirm); convention for submissions | M |
| NZCA-FORM-006 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |
| NZCA-FORM-007 | The first page (cover sheet) is not numbered and the next page is numbered 1, as the High Court Rules 2016 r 5.7 require in the High Court; numbers centred at the foot. Confirm this court's rule. | Rules on the form of documents (confirm) | M |
| NZCA-FORM-008 | First page: the court's name (English, then te reo Māori), the file number at the top right, the title of the proceeding (UNDER / IN THE MATTER OF lines, then BETWEEN and AND, each party's name in capitals with its description beneath), the description of the document and its date between rules, and at the foot the solicitor's and counsel's names and contact details. | Rules on the first page of documents (confirm); te reo Māori names: the court's own judgment headings | M |
| NZCA-FORM-009 | Te reo Māori court name under the English one (lib/typst/nz/nz-doc.typ, `court-heading`). `te_reo: false` in the frontmatter omits it. Confirm whether a rule or practice note requires it. | the court's judgment headings (convention, confirm) | C |

### Contents

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZCA-CONT-001 | Submissions: front sheet as FORM-008 with "Submissions for the appellant/respondent" and date; "May it please the Court"; issues, facts, argument, relief; footnoted citations; counsel's signature. | CAR and PN (confirm) | M |
| NZCA-CONT-002 | Certificate on the front sheet that the submissions are suitable for publication (`certificate:`). Whether one is required, and its words, to confirm; the template prints the text given. | PN (confirm) | M |
| NZCA-CONT-003 | Page or word limit for submissions: to confirm, then set `params.page_limit`. | CAR and PN (confirm) | M |

## Not implemented

- Page or word limits: none set (`DEF-LEN-001` skips) until the rule is confirmed; then set `params.page_limit` in `eval.yaml`.
- No real filed example is in `usage/` yet (none could be fetched), so `DEF-COVER-002` compares nothing. Every `INPUT-*-2.md` is fictional.
- LaTeX and DOCX engines: not built for New Zealand.
