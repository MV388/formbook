# High Court of New Zealand: rules

Alias `nzhc`. Scope: documents filed in civil proceedings, set by the templates in this folder.

Verified against the High Court Rules 2016 (LI 2016/225), version as at 4 September 2026, on 2026-12-02.
Verified against the Oaths and Declarations Act 1957, version as at 27 November 2025, on 2026-12-05.
Verified against the High Court practice notes current on 2026-12-05 (HCPN 2019/1, Proceeding Timeline, Commercial List, revocation notice) and the Senior Courts Civil Electronic Document Protocol 2019 on 2026-12-05.
Re-check cadence: when the Rules Committee publishes an amendment to the High Court Rules, and at least annually (next routine review by 2027-12-02).

Checked against the rule text: every row citing **HCR**, a Schedule 1 form, **ODA**, **HCPN** or **PROT** below.
The High Court's other current practice notes concern criminal proceedings, remote participation, the Takutai
Moana Act and the content of a draft timetable for trial (r 7.5B), not the form of these documents.

## Sources

| Tag | Source | URL |
|---|---|---|
| HCR | High Court Rules 2016 (LI 2016/225), version as at 4 September 2026 (Parliamentary Counsel Office PDF). Part 5 (rr 5.2 to 5.16 form of documents; rr 5.22 to 5.27 notice of proceeding and statement of claim; r 5.44 memorandum on first document; r 5.48 statement of defence), Part 7 (r 7.19 interlocutory applications; r 7.39 synopsis of argument), Part 8 (r 8.19 particular disclosure), Part 9 (rr 9.73, 9.76, 9.77 affidavits), Schedule 1 forms G 1, G 2, G 3, G 10, G 31, G 32 | https://www.legislation.govt.nz/secondary-legislation/pco-drafted/2016/225/en/2026-09-04.pdf |
| HCPN | High Court practice notes (Courts of New Zealand) read on 2026-12-05: HCPN 2019/1, the use of electronic common bundles and casebooks (14 March 2019); Proceeding Timeline practice note (general civil proceedings commenced on or after 1 January 2026); Commercial List practice note (issued 2 December 2026); notice of revocation of practice notes (31 March 2025) | https://www.courtsofnz.govt.nz/going-to-court/practice-directions/practice-notes/high-court |
| PROT | Senior Courts Civil Electronic Document Protocol 2019 (version 2), with which HCPN 2019/1 is read | https://www.courtsofnz.govt.nz/assets/6-Going-to-Court/practice-directions/practice-notes/all-benches/Senior-Courts-Civil-Electronic-Document-Protocol-2019-v2.pdf |
| ODA | Oaths and Declarations Act 1957, version as at 27 November 2025 (Parliamentary Counsel Office PDF supplied by the user): s 3 (form in which an oath is taken), s 4 (affirmation instead of oath; s 4(3) the written form and the form instead of jurat) | https://www.legislation.govt.nz/act/public/1957/0088/latest/whole.html |

Kinds: **M** = mandated by a rule (or, where a practice note is cited, by that practice note). **C** = convention (the template's choice where the rules leave it open). **T** = project rule of this repo. **A** = author responsibility (content the filer supplies).

A document that does not comply with rr 5.3 to 5.16 may be received for filing only by leave of a Judge or the Registrar (r 5.2(1)).

## Requirements

IDs are stable. Never renumber; retire an ID by marking it `(withdrawn)`.

### Page form

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZHC-FORM-001 | Paper of medium weight and good quality; each sheet A4 (pdfinfo 595.276 x 841.89 pt). Template: `paper: "a4"`. | HCR r 5.3 | M |
| NZHC-FORM-002 | A left margin of at least one-quarter of the width of the paper (52.5 mm on A4) on each page; if the reverse side of a page is used, a margin of that width on its right. Template: left 52.5 mm, one side only. The rules set no right, top or bottom margin; the template uses 25 mm. | HCR r 5.5 | M (left); C (others) |
| NZHC-FORM-003 | Contents legible and clearly typed or printed (the date may be handwritten). The rules name no typeface or size; the template uses 12 pt Liberation Serif (Times New Roman metrics), footnotes 10 pt. | HCR r 5.4 | M (legible); C (face, size) |
| NZHC-FORM-004 | Line spacing: the rules set none; the template uses 1.5 lines in the body and single spacing in quotations, headings, the cover sheet and closing blocks. | none | C |
| NZHC-FORM-005 | Every document divided into paragraphs numbered consecutively from 1; each paragraph confined so far as possible to a single topic. Template: every `1.` item is numbered through the whole document. | HCR r 5.14 | M |
| NZHC-FORM-006 | Numbers expressed in figures, not words. | HCR r 5.15 | A |
| NZHC-FORM-007 | The first sheet is a cover sheet; it is not numbered; each page after it is numbered consecutively from 1. Template: page number centred at the foot, the page after the cover printing 1. All sheets securely fastened (paper filing). | HCR r 5.7 | M |
| NZHC-FORM-008 | If a document is signed, the signatory's name appears immediately below the signature, typed or printed. Template: the name under the signature line. | HCR r 5.6 | M |
| NZHC-FORM-009 | Every font embedded; every embedded font the declared family. | project (DEF-FONT-001, DEF-FONT-002) | T |

### Cover sheet and heading

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZHC-COVER-001 | Immediately below the heading, an accurate description of the document, including words indicating the party by whom or on whose behalf it is filed, and "application without notice" for an application so made. Template: `title` and `subtitle` below the heading; the words are the filer's. | HCR r 5.8 | M (place); A (words) |
| NZHC-COVER-002 | Every document has the proper heading of the proceeding. | HCR r 5.9 | M |
| NZHC-COVER-003 | The cover sheet of an originating document and of a notice of interlocutory application includes only: the heading; the description; the next event date, if allocated; the Judge or Associate Judge assigned, if any; the r 5.16 details; with ample space between the description and the r 5.16 details for a minute. Template: `cover-only: true` in `statement-of-claim`, `interlocutory-application` and `notice-of-proceeding` prints no date line and refuses `cover_lines` and `certificate`; `next_event:` and `judge:` print "Next event date:" and "Judicial officer:". | HCR r 5.10 | M |
| NZHC-COVER-004 | Heading of a statement of claim: the number of the proceeding; the registry in English and te reo Māori; the title of any enactment conferring the jurisdiction relied on; the testator, or the instrument's maker or parties and date, or the enactment and sections, where relief concerns their validity or interpretation; the full name, place of residence and occupation of every plaintiff and defendant so far as known; in form G 1. Template: `file_number`, `registry`, `matters` (Under / In the matter of), each party's `names`, `description` and `role`. Form G 1 prints "No:" before the number; the template sets the number alone at the top right, as filings commonly do. | HCR r 5.11, form G 1 | M |
| NZHC-COVER-005 | Heading of other documents may be abbreviated: initials for first names; "and another" or "and others"; residences and descriptions omitted; names of corporations in full, without stating incorporation. | HCR r 5.13 | A |
| NZHC-COVER-006 | At the foot of the cover sheet: the solicitor or firm presenting it and any filing agent; the name and telephone number of the person dealing with the proceeding; any PO box or document exchange; any fax number and email address. Template: `foot:` columns. | HCR r 5.16 | M (place); A (details) |
| NZHC-COVER-007 | Court name "In the High Court of New Zealand / <Registry> Registry / I te Kōti Matua o Aotearoa / <Te reo name> Rohe", the registry names in both languages from the table in form G 1 (lib/typst/nz/nz-doc.typ `place-names-mi`, all 19 registries). | HCR r 5.11(1)(b), form G 1 | M |

### Contents by document type

| ID | Requirement | Source | Kind |
|---|---|---|---|
| NZHC-CONT-001 | A notice of proceeding is filed with every statement of claim: signed by the plaintiff or its solicitor, in form G 2, with a Registrar's memorandum in form G 3 attached. Folder `notice-of-proceeding`; the sample carries the forms' words. | HCR rr 5.22, 5.23, forms G 2, G 3 | M |
| NZHC-CONT-002 | Statement of claim: the general nature of the claim; particulars of time, place, amounts, persons and instruments; the basis and rate of any interest claimed; the relief sought at the end, and with 2 or more causes of action the relief on each immediately after it. Template: lettered `1)` relief lists. | HCR rr 5.26, 5.27 | M (A for content) |
| NZHC-CONT-003 | At the end of the first document a party files, a memorandum stating who filed it, the solicitor and firm (and any agent and postal address), the address for service and any PO box, document exchange, fax or email for service; it may be in form G 10. Template: `address_for_service:` prints form G 10's Statement A (party in person), B (solicitor) or C (solicitor with agent) in the form's words. | HCR r 5.44, form G 10 | M |
| NZHC-CONT-004 | Statement of defence: admits or denies each allegation of fact, not evasively; affirmative defences pleaded; particulars given. | HCR r 5.48 | A |
| NZHC-CONT-005 | Interlocutory application: the relief sought and its grounds; the enactments, principles or decisions relied on; in form G 31 (on notice) or G 32 (without notice). Template: `to:` prints the forms' addressees ("To the Registrar of the High Court at <place> / and / To <party>"); the sample follows form G 31's paragraphs. Form G 32's certificate and grounds for proceeding without notice are written in the INPUT. | HCR r 7.19, forms G 31, G 32 | M |
| NZHC-CONT-006 | Synopsis of argument on a defended interlocutory application: the general nature of the case, a chronology of the material facts and the principal submissions, together not more than 10 pages, with an indexed and paginated set of documents and a list of authorities. Folder `synopsis-of-argument`; `eval.yaml` sets `page_limit: 11` (the cover sheet plus 10). | HCR r 7.39 | M |
| NZHC-CONT-007 | Affidavit: in the first person; the deponent's full name, occupation and place of residence; signed by the deponent; the taker signs after the deponent and states the date and place of swearing or affirming and the taker's qualification. Template: the opening line from `deponent:`; the jurat from `jurat:`. | HCR r 9.76(1), (3) | M |
| NZHC-CONT-008 | An affidavit of more than 1 page is initialled by the deponent and the taker on each page, other than the cover sheet, before the page with the taker's statement. Template: 2 initials boxes at the right of the footer on those pages (`initials: true`). | HCR r 9.76(4) | M |
| NZHC-CONT-009 | Exhibits marked with a distinguishing letter or number, annexed where practicable and not larger than A4, each identified by a note made on it and signed by the taker. Template: one exhibit note page per `exhibits:` entry, to go on or before the exhibit. | HCR r 9.77 | M |
| NZHC-CONT-010 | A sworn affidavit is sworn under the Oaths and Declarations Act 1957 before a person authorised to administer oaths (a lawyer, a Registrar or a Justice of the Peace in New Zealand, r 9.85); an affirmed affidavit complies with that Act, whose s 4(3) prescribes the words: an affirmation in writing begins "I, AB, of [specify], solemnly and sincerely affirm", and the form instead of jurat is "Affirmed at [place, date] before me." Template: `oath: affirm` prints those words, and the jurat of an affirmation reads "AFFIRMED at <place> <date> before me."; `oath: swear` (the default) prints "swear" and "SWORN at <place> <date> before me:", whose words the Act does not prescribe (convention). The taker's qualification defaults to "A Solicitor of the High Court of New Zealand" (`jurat.before` changes it). | HCR rr 9.73, 9.85; ODA ss 3, 4(3) | M (affirmation); C (oath wording) |
| NZHC-CONT-011 | Memorandum of counsel: the rules on the form of documents (rr 5.3 to 5.16) apply; its contents are the filer's. The practice notes prefer joint memoranda: for any Applications or Directions list appearance on the Commercial List, and, where an alternative timetable for factual evidence is proposed, one joint memorandum filed with the Proceeding Timeline (separate memoranda on disputed timetables are not to be filed). The template sets a joint memorandum like any other (title it so; list each counsel in `signature:`). | HCR rr 5.3–5.16; HCPN (Commercial List para 16(f); Proceeding Timeline para 10) | M (form); A (content) |
| NZHC-CONT-012 | Court documents such as pleadings, affidavits and lists of documents continue to be filed in hard copy; electronic common bundles and casebooks (pleadings, evidence, common bundle, submissions, authorities) are for trials, under the protocol: searchable PDF, cross-references in double square brackets such as [[301.0158]], hyperlinked. The template's PDF prints on A4 and is searchable; it prints cross-references as written but does not create the hyperlinks. | HCPN 2019/1 paras 1.3, 2.2–2.3; PROT para 10.2 | M (template: links not made) |
| NZHC-CONT-013 | General civil proceedings commenced on or after 1 January 2026: the plaintiff files a Proceeding Timeline, on the Ministry of Justice template, after conferring with the other parties. No template here (the Ministry's form is not in this repository). | HCPN (Proceeding Timeline paras 1, 6–9) | A |

## Not implemented

- No real filed example is in any `usage/` folder yet, so `DEF-COVER-002` compares nothing. Every `INPUT-*-2.md` is fictional.
- Form G 32 (application without notice) and form G 33 (notice of opposition) have no sample of their own.
- The Proceeding Timeline (NZHC-CONT-013) is the Ministry of Justice's template, not built here.
- LaTeX and DOCX engines: not built.
