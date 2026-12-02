# High Court of New Zealand: rules

Alias `nzhc`. Scope: documents filed by counsel or a solicitor in civil proceedings, set by the templates in this folder.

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
| HCR | High Court Rules 2016 (Schedule 2 to the Senior Courts Act 2016), Part 5 Documents (form, first page, address for service), Part 7 interlocutory applications, Part 9 affidavits | https://www.legislation.govt.nz/act/public/2016/0048/latest/whole.html |
| PN | High Court practice notes and guidelines (Courts of New Zealand) | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/ |

Kinds: **M** = expected to be mandated by a rule (to confirm). **C** = convention of New Zealand practice (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility.

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZHC-FORM-001 | A4 paper (210 x 297 mm; pdfinfo 595.276 x 841.89 pt). Template: `paper: "a4"`. | Rules on the form of documents (confirm) | M |
| NZHC-FORM-002 | Margins. Template: left 45 mm (binding), right, top and bottom 25 mm, chosen to exceed any margin the rules are likely to set. Confirm the rule's numbers. | Rules on the form of documents (confirm) | M |
| NZHC-FORM-003 | Type: body 12 pt, footnotes 10 pt, Liberation Serif (Times New Roman metrics). Confirm the minimum size and whether a face is named. | Rules or practice note (confirm) | M |
| NZHC-FORM-004 | Line spacing: 1.5 lines in the body (20.7 pt at 12 pt); quotations, headings, the first page and closing blocks single-spaced. Confirm. | Rules or practice note (confirm) | M |
| NZHC-FORM-005 | Paragraphs numbered consecutively through the document (1., 2., 3.; sub-paragraphs (a), (i), (A)), so each can be cited as [n]. | Rules for pleadings and affidavits (confirm); convention for submissions | M |
| NZHC-FORM-006 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |
| NZHC-FORM-007 | Pages numbered at the foot, centred, from page 2; the first page (front sheet) carries no number. | convention | C |
| NZHC-FORM-008 | First page: the court's name (English, then te reo Māori), the file number at the top right, the title of the proceeding (UNDER / IN THE MATTER OF lines, then BETWEEN and AND, each party's name in capitals with its description beneath), the description of the document and its date between rules, and at the foot the solicitor's and counsel's names and contact details. | Rules on the first page of documents (confirm); te reo Māori names: the court's own judgment headings | M |
| NZHC-FORM-009 | Te reo Māori court name under the English one (lib/typst/nz/nz-doc.typ, `court-heading`). `te_reo: false` in the frontmatter omits it. Confirm whether a rule or practice note requires it. | the court's judgment headings (convention, confirm) | C |

### Contents

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZHC-CONT-001 | Statement of claim: numbered paragraphs, causes of action under headings, the relief claimed after each cause of action (a lettered `1)` list), signature. | HCR Part 5, statement of claim rules (confirm) | M |
| NZHC-CONT-002 | The first document a party files ends with a memorandum naming who filed it, the party's address for service and the other ways documents may be served (post, document exchange, email): `address_for_service:` in the frontmatter. The standing words are the template's (lib `service-block`); confirm them against the rule. | HCR Part 5, address for service (confirm) | M |
| NZHC-CONT-003 | Interlocutory application on notice: addressed to the Registrar and the other parties (`to:`); the orders sought, the grounds of each, the rules or enactments relied on, the affidavits relied on; signed; schedules after the signature (`[signature]` marker). | HCR Part 7 and its prescribed form (confirm) | M |
| NZHC-CONT-004 | Affidavit: opening "I, <name>, of <place>, <occupation>, swear:" (or affirm), numbered paragraphs, jurat (place, date, before whom), the deponent's signature; the last paragraph is kept on the jurat's page; an exhibit note for each exhibit. | HCR Part 9 and the Oaths and Declarations Act 1957 (confirm) | M |
| NZHC-CONT-005 | Memorandum of counsel and synopsis of submissions: "May it please the Court", numbered paragraphs, footnoted citations, counsel's signature. Length limits for a synopsis: confirm in the practice note. | PN (confirm) | C |

## Not implemented

- Page or word limits: none set (`DEF-LEN-001` skips) until the rule is confirmed; then set `params.page_limit` in `eval.yaml`.
- No real filed example is in `usage/` yet (none could be fetched), so `DEF-COVER-002` compares nothing. Every `INPUT-*-2.md` is fictional.
- LaTeX and DOCX engines: not built for New Zealand.
