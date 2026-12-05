# District Court of New Zealand: rules

Alias `nzdc`. Scope: documents filed in civil proceedings, set by the templates in this folder.

Verified against the District Court Rules 2014 (LI 2014/179), version as at 23 September 2026, on 2026-12-05.
Re-check cadence: when the Rules Committee amends the District Court Rules, and at least annually (next routine review by 2027-12-05).

Checked against the rule text: every row citing **DCR** below. The District Court has no current practice note on the form of civil documents (checked 2026-12-05).
(An earlier check, on 2026-12-02, used a 2017 reprint; against the current version the only change to the rules
these templates follow is that, since 1 April 2022, the registry is shown in English and te reo Māori.)

## Sources

| Tag | Source | URL |
|---|---|---|
| DCR | District Court Rules 2014 (LI 2014/179), version 111 as at 23 September 2026 (Parliamentary Counsel Office PDF): Part 5 rr 5.5 to 5.19 (form of documents, cover sheet, headings, foot of cover sheet), rr 5.25 and 5.26 and Schedule 2 form 1 (notice of proceeding), rr 5.28 to 5.30 (statement of claim), r 5.47 and form 12 (memorandum on first document), form 2 (general heading and the table of registry names) (file supplied by the user; URL in the pattern of the earlier version links) | https://www.legislation.govt.nz/secondary-legislation/pco-drafted/2014/179/en/2026-09-23.pdf |
| PN | District Court practice notes, as listed by the Courts of New Zealand on 2026-12-05: protocols for remote participation (civil, family, criminal) and notices revoking historic practice notes; none on the form of civil documents | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/practice-notes/district-court |

Kinds: **M** = mandated by a rule (or, where a practice note is cited, by that practice note). **C** = convention (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility (content the filer supplies).

A document that does not comply with these rules may be received for filing only by leave of a Judge or the Registrar (r 5.5).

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
| NZDC-FORM-007 | The first sheet is a cover sheet, not numbered; each page after it numbered consecutively from 1; all sheets securely fastened at the time of filing and service. | DCR r 5.10 | M |
| NZDC-FORM-008 | An original signature, with the signatory's name typed or printed immediately below it. | DCR r 5.9 | M |
| NZDC-FORM-009 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |

### Cover sheet and heading

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZDC-COVER-001 | Immediately below the heading, an accurate description of the document, with words indicating the party filing it, and "application without notice" where so. | DCR r 5.11 | M |
| NZDC-COVER-002 | The cover sheet of an originating document and of a notice of interlocutory application includes only the heading, the description, the next event date, the assigned Judge, and the r 5.19 details, with space for a minute. Template: `cover-only: true` in `statement-of-claim` and `notice-of-proceeding`. | DCR r 5.13 | M |
| NZDC-COVER-003 | Heading of a statement of claim: the number of the proceeding; the registry, in English and te reo Māori; any enactment relied on; the instrument or enactment concerned; the full name, place of residence and occupation of every party; in form 2 ("In the District Court / [Name of registry] / No: ..."). Template: `file_number`, `place`, `matters`, each party's `names`, `description`, `role`. | DCR r 5.14, form 2 | M |
| NZDC-COVER-004 | Registry names in both languages from the table in forms 1 and 2 (all 58 registries; lib/typst/nz/nz-doc.typ `dc-place-names-mi`; `place_mi:` overrides). The template prints "IN THE DISTRICT COURT AT <PLACE>" and "I TE KŌTI-Ā-ROHE KI <TE REO NAME>": the registry in both languages, as r 5.14(1)(b) requires, with the court's own te reo Māori name as District Court judgments print it (the rules do not give one). | DCR r 5.14(1)(b), forms 1, 2 | M (registry); C (court's te reo name) |
| NZDC-COVER-005 | Other documents may use an abbreviated heading (initials, "and others", no residences or descriptions, corporations in full). | DCR r 5.16 | A |
| NZDC-COVER-006 | At the foot of the cover sheet: the solicitor or firm and any agent; the name and telephone number of the person dealing; any PO box or document exchange; any fax and email. | DCR r 5.19 | M (place); A (details) |

### Contents

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZDC-CONT-001 | Statement of claim: the general nature of the claim; particulars; the basis and rate of any interest; the relief at the end, and with 2 or more causes of action the relief on each immediately after it. | DCR rr 5.29, 5.30 | M (A for content) |
| NZDC-CONT-002 | At the end of the first document a party files, a memorandum stating who filed it and the address for service and other means of service; it may be in form 12, whose words match High Court form G 10. Template: `address_for_service:`. | DCR r 5.47, form 12 | M |
| NZDC-CONT-003 | A notice of proceeding is filed with every statement of claim: signed by the plaintiff or its solicitor; stating where and within what time a statement of defence must be filed (25 working days; 30 if served outside New Zealand); warning that judgment may be given in the defendant's absence; in form 1, with its "Information for defendant(s)". Folder `notice-of-proceeding`; the sample carries the form's words. | DCR rr 5.25, 5.26, form 1 | M |

## Not implemented

- No real filed example is in `usage/` yet. The samples are fictional.
- Form 1's notice for a defendant served overseas is not in the sample; add it from the form where it applies.
- LaTeX and DOCX engines: not built.
