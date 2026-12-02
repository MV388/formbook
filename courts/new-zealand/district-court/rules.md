# District Court of New Zealand: rules

Alias `nzdc`. Scope: documents filed by counsel or a solicitor in civil proceedings, set by the templates in this folder.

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
| DCR | District Court Rules 2014 (form of documents, statement of claim, address for service) | https://www.legislation.govt.nz/regulation/public/2014/0179/latest/whole.html |
| PN | District Court practice notes (District Court of New Zealand) | https://www.districtcourts.govt.nz/ |

Kinds: **M** = expected to be mandated by a rule (to confirm). **C** = convention of New Zealand practice (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility.

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZDC-FORM-001 | A4 paper (210 x 297 mm; pdfinfo 595.276 x 841.89 pt). Template: `paper: "a4"`. | Rules on the form of documents (confirm) | M |
| NZDC-FORM-002 | Margins. Template: left 52.5 mm, one-quarter of the page width, which the High Court Rules 2016 r 5.5 require in the High Court; right, top and bottom 25 mm. Confirm this court's rule. | Rules on the form of documents (confirm) | M |
| NZDC-FORM-003 | Type: body 12 pt, footnotes 10 pt, Liberation Serif (Times New Roman metrics). Confirm the minimum size and whether a face is named. | Rules or practice note (confirm) | M |
| NZDC-FORM-004 | Line spacing: 1.5 lines in the body (20.7 pt at 12 pt); quotations, headings, the first page and closing blocks single-spaced. Confirm. | Rules or practice note (confirm) | M |
| NZDC-FORM-005 | Paragraphs numbered consecutively through the document (1., 2., 3.; sub-paragraphs (a), (i), (A)), so each can be cited as [n]. | Rules for pleadings and affidavits (confirm); convention for submissions | M |
| NZDC-FORM-006 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |
| NZDC-FORM-007 | The first page (cover sheet) is not numbered and the next page is numbered 1, as the High Court Rules 2016 r 5.7 require in the High Court; numbers centred at the foot. Confirm this court's rule. | Rules on the form of documents (confirm) | M |
| NZDC-FORM-008 | First page: the court's name (English, then te reo Māori), the file number at the top right, the title of the proceeding (UNDER / IN THE MATTER OF lines, then BETWEEN and AND, each party's name in capitals with its description beneath), the description of the document and its date between rules, and at the foot the solicitor's and counsel's names and contact details. | Rules on the first page of documents (confirm); te reo Māori names: the court's own judgment headings | M |
| NZDC-FORM-009 | Te reo Māori court name under the English one (lib/typst/nz/nz-doc.typ, `court-heading`). `te_reo: false` in the frontmatter omits it. Confirm whether a rule or practice note requires it. | the court's judgment headings (convention, confirm) | C |

### Contents

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZDC-CONT-001 | Statement of claim: numbered paragraphs, causes of action under headings, relief as a lettered `1)` list, signature, address-for-service memorandum (`address_for_service:`). Confirm the District Court's own first-page and service rules, which may differ from the High Court's. | DCR (confirm) | M |
| NZDC-CONT-002 | Heading "IN THE DISTRICT COURT AT <PLACE>" and "I TE KŌTI-Ā-ROHE KI <TE REO PLACE NAME>" (`place:`, `place_mi:`). | the court's judgment headings (confirm) | C |

## Not implemented

- Page or word limits: none set (`DEF-LEN-001` skips) until the rule is confirmed; then set `params.page_limit` in `eval.yaml`.
- No real filed example is in `usage/` yet (none could be fetched), so `DEF-COVER-002` compares nothing. Every `INPUT-*-2.md` is fictional.
- LaTeX and DOCX engines: not built for New Zealand.
