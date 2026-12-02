# Supreme Court of New Zealand: rules

Alias `nzsc`. Scope: documents filed by counsel or a solicitor in civil proceedings, set by the templates in this folder.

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
| SCR | Supreme Court Rules 2004 (format of documents, application for leave to appeal, submissions) | https://www.legislation.govt.nz/regulation/public/2004/0427/latest/whole.html |
| SCA | Senior Courts Act 2016, ss 68 to 75 (appeals to the Supreme Court; leave criteria in s 74) | https://www.legislation.govt.nz/act/public/2016/0048/latest/whole.html |
| PN | Supreme Court practice notes and guidelines (Courts of New Zealand) | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/ |

Kinds: **M** = expected to be mandated by a rule (to confirm). **C** = convention of New Zealand practice (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility.

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZSC-FORM-001 | A4 paper (210 x 297 mm; pdfinfo 595.276 x 841.89 pt). Template: `paper: "a4"`. | Rules on the form of documents (confirm) | M |
| NZSC-FORM-002 | Margins. Template: left 52.5 mm, one-quarter of the page width, which the High Court Rules 2016 r 5.5 require in the High Court; right, top and bottom 25 mm. Confirm this court's rule. | Rules on the form of documents (confirm) | M |
| NZSC-FORM-003 | Type: body 12 pt, footnotes 10 pt, Liberation Serif (Times New Roman metrics). Confirm the minimum size and whether a face is named. | Rules or practice note (confirm) | M |
| NZSC-FORM-004 | Line spacing: 1.5 lines in the body (20.7 pt at 12 pt); quotations, headings, the first page and closing blocks single-spaced. Confirm. | Rules or practice note (confirm) | M |
| NZSC-FORM-005 | Paragraphs numbered consecutively through the document (1., 2., 3.; sub-paragraphs (a), (i), (A)), so each can be cited as [n]. | Rules for pleadings and affidavits (confirm); convention for submissions | M |
| NZSC-FORM-006 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |
| NZSC-FORM-007 | The first page (cover sheet) is not numbered and the next page is numbered 1, as the High Court Rules 2016 r 5.7 require in the High Court; numbers centred at the foot. Confirm this court's rule. | Rules on the form of documents (confirm) | M |
| NZSC-FORM-008 | First page: the court's name (English, then te reo Māori), the file number at the top right, the title of the proceeding (UNDER / IN THE MATTER OF lines, then BETWEEN and AND, each party's name in capitals with its description beneath), the description of the document and its date between rules, and at the foot the solicitor's and counsel's names and contact details. | Rules on the first page of documents (confirm); te reo Māori names: the court's own judgment headings | M |
| NZSC-FORM-009 | Te reo Māori court name under the English one (lib/typst/nz/nz-doc.typ, `court-heading`). `te_reo: false` in the frontmatter omits it. Confirm whether a rule or practice note requires it. | the court's judgment headings (convention, confirm) | C |

### Contents

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZSC-CONT-001 | Application for leave to appeal: addressed to the Registrar and the respondent (`to:`); the decision appealed against; the proposed grounds; why the s 74 criteria are met; signed. Confirm the prescribed form and any length limit. | SCR and SCA s 74 (confirm) | M |
| NZSC-CONT-002 | Submissions on the appeal: front sheet as FORM-008; "May it please the Court"; footnoted citations; counsel's signature; publication certificate (`certificate:`) if required. | SCR and PN (confirm) | M |
| NZSC-CONT-003 | Page or word limits for leave applications and submissions: to confirm, then set `params.page_limit`. | SCR and PN (confirm) | M |

## Not implemented

- Page or word limits: none set (`DEF-LEN-001` skips) until the rule is confirmed; then set `params.page_limit` in `eval.yaml`.
- No real filed example is in `usage/` yet (none could be fetched), so `DEF-COVER-002` compares nothing. Every `INPUT-*-2.md` is fictional.
- LaTeX and DOCX engines: not built for New Zealand.
