# District Court of New Zealand: rules

Alias `nzdc`. Scope: documents filed in civil proceedings, set by the templates in this folder.

Verified against the District Courts Rules 2014 (LI 2014/179), reprint as at 4 January 2017, on 2026-12-02.
Re-check cadence: now, against the current District Court Rules 2014 (next routine review by 2026-12-31), then when the Rules Committee amends them and at least annually.

**The version read is out of date.** It is a reprint as at 4 January 2017, before the District Court Act 2016 came
into force on 1 March 2017 (which renamed the court and the rules) and before later amendments. In the High Court
the te reo Māori registry names entered the heading form on 1 September 2017; the 2017 District Court form 2
read here has no te reo Māori line. Every row below must be re-checked against the current version.

## Sources

| Tag | Source | URL |
|---|---|---|
| DCR | District Courts Rules 2014 (LI 2014/179), reprint as at 4 January 2017 (Parliamentary Counsel Office PDF): Part 5 rr 5.5 to 5.19 (form of documents, cover sheet, headings, foot of cover sheet), rr 5.28 to 5.30 (statement of claim), r 5.47 and form 12 (memorandum on first document), form 2 (general heading) | https://www.legislation.govt.nz/secondary-legislation/pco-drafted/2014/179/en/2017-01-04.pdf |
| DCR-CURRENT | District Court Rules 2014, current version. Not yet read. | https://www.legislation.govt.nz/ |

Kinds: **M** = mandated by a rule. **C** = convention (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility (content the filer supplies).

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZDC-FORM-001 | Paper of medium weight and good quality; each sheet A4. | DCR r 5.6 | M |
| NZDC-FORM-002 | A left margin of at least one-quarter of the width of the paper (52.5 mm on A4); on a reverse side, on the right. Template: 52.5 mm left, one side only; right, top and bottom 25 mm (no rule). | DCR r 5.8 | M (left); C (others) |
| NZDC-FORM-003 | Contents legible and clearly typed or printed. No typeface or size named; the template uses 12 pt Liberation Serif, footnotes 10 pt. | DCR r 5.7 | M (legible); C (face, size) |
| NZDC-FORM-004 | Line spacing: no rule; the template uses 1.5 lines in the body. | none | C |
| NZDC-FORM-005 | Every document divided into paragraphs numbered consecutively from 1, each confined so far as possible to a single topic. | DCR r 5.17 | M |
| NZDC-FORM-006 | Numbers in figures, not words. | DCR r 5.18 | A |
| NZDC-FORM-007 | The first sheet is a cover sheet, not numbered; each page after it numbered consecutively from 1. | DCR r 5.10 | M |
| NZDC-FORM-008 | An original signature, with the signatory's name typed or printed immediately below it. | DCR r 5.9 | M |
| NZDC-FORM-009 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |

### Cover sheet and heading

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZDC-COVER-001 | Immediately below the heading, an accurate description of the document, with words indicating the party filing it, and "application without notice" where so. | DCR r 5.11 | M |
| NZDC-COVER-002 | The cover sheet of an originating document and of a notice of interlocutory application includes only the heading, the description, the next event date, the assigned Judge, and the r 5.19 details, with space for a minute. Template: `cover-only: true` in `statement-of-claim`. | DCR r 5.13 | M |
| NZDC-COVER-003 | Heading of a statement of claim: the number of the proceeding; the registry; any enactment relied on; the instrument or enactment concerned; the full name, place of residence and occupation of every party; in form 2 ("In the District Court / [Name of registry] / No: ..."). Template: `file_number`, `place`, `matters`, each party's `names`, `description`, `role`. | DCR r 5.14, form 2 | M |
| NZDC-COVER-004 | Court name: the template prints "IN THE DISTRICT COURT AT <PLACE>" and "I TE KŌTI-Ā-ROHE KI <TE REO NAME>", as District Court judgments are headed. The 2017 form 2 read here has "In the District Court" and the registry name, with no te reo Māori line: check the current form. | DCR form 2 (2017; check current) | M (unverified for current) |
| NZDC-COVER-005 | Other documents may use an abbreviated heading (initials, "and others", no residences or descriptions, corporations in full). | DCR r 5.16 | A |
| NZDC-COVER-006 | At the foot of the cover sheet: the solicitor or firm and any agent; the name and telephone number of the person dealing; any PO box or document exchange; any fax and email. | DCR r 5.19 | M (place); A (details) |

### Contents

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZDC-CONT-001 | Statement of claim: the general nature of the claim; particulars; the basis and rate of any interest; the relief at the end, and with 2 or more causes of action the relief on each immediately after it. | DCR rr 5.29, 5.30 | M (A for content) |
| NZDC-CONT-002 | At the end of the first document a party files, a memorandum stating who filed it and the address for service and other means of service; it may be in form 12, whose words match High Court form G 10. Template: `address_for_service:`. | DCR r 5.47, form 12 | M |

## Not implemented

- No real filed example is in `usage/` yet. The sample is fictional.
- A notice of proceeding (rr 5.25, 5.26) has no District Court template yet.
- LaTeX and DOCX engines: not built.
