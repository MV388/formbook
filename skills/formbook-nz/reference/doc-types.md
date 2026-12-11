# New Zealand document types: what each must contain

One row per template. The template sets the page (A4, a left margin of a quarter of the page width, 12 pt type,
numbering, cover sheet); these are the things the **content and header** must supply, with the rule. The full list,
with every requirement the template handles, is the court's `rules.md`. Rule abbreviations: HCR High Court Rules
2016, DCR District Court Rules 2014, CAR Court of Appeal (Civil) Rules 2005, SCR Supreme Court Rules 2004, ODA Oaths
and Declarations Act 1957, PN practice note.

Every document: the description of the document names the filing party (HCR r 5.8, DCR r 5.11; the appellate
templates use "for the appellant" etc.); every paragraph numbered (HCR r 5.14, DCR r 5.17); in the High Court and
District Court, numbers in figures (HCR r 5.15, DCR r 5.18) and, at the foot of the cover sheet, the solicitor or
firm, the name and telephone of the person dealing, any PO box or DX, and any email (HCR r 5.16, DCR r 5.19).

## High Court (`nzhc`, `courts/new-zealand/high-court/…`)

| Folder | Document | Header must have | Content must have |
|---|---|---|---|
| `statement-of-claim` | Statement of claim (starts the proceeding) | `registry`, `file_number`, each party's `names`, `description` (place of residence and occupation, HCR r 5.11(1)(g)) and `role`; any enactment as `matters: [{label: Under, …}]` (r 5.11(1)(c)); `title` "Statement of claim of the plaintiff"; `foot`; `signature`; `address_for_service` if it is the plaintiff's first document (r 5.44). No `cover_lines` or `certificate`: the cover sheet carries only what r 5.10 allows (`next_event`, `judge` if allocated) | The nature of the claim and particulars (r 5.26(a)-(b)); the basis and rate of any interest (r 5.26(c)); the relief after each cause of action, as a lettered `1)` list (r 5.27). File it with a notice of proceeding (r 5.22) |
| `notice-of-proceeding` | Notice of proceeding (form G 2, with form G 3 memorandum) | As the statement of claim; `signature` of the plaintiff or its solicitor (r 5.23(1)(a)); `signature_date_label: "Date:"` | The words of forms G 2 and G 3 (in the sample), with the place of trial and the legal aid statement chosen |
| `statement-of-defence` | Statement of defence | `title` "Statement of defence of the first defendant" (etc.); `address_for_service` if it is the defendant's first document | An admission or denial of each allegation of fact, not evasive; affirmative defences pleaded; particulars (r 5.48) |
| `interlocutory-application` | Interlocutory application on notice (form G 31) | `to:` the Registrar of the High Court at <registry>, then the parties to be served; `title` naming the party and the order; `next_event`, `judge` if allocated (no date line or other cover lines, r 5.10) | "This document notifies you that—"; the orders sought; the grounds of each; the rules, principles or decisions relied on (r 7.19); the supporting affidavit (r 7.20). An application without notice uses form G 32 and "application without notice" in its description (r 5.8(2)(b)) |
| `affidavit` | Affidavit | `deponent` (full name, place of residence, occupation: r 9.76(1)(b)); `oath: swear` or `oath: affirm` (ODA s 4(3)); `jurat` (place, when, before whom: r 9.76(3)); `exhibits` (mark and description: r 9.77) | First person (r 9.76(1)(a)); only admissible matters (r 9.76(1)(d)). The template adds the initials boxes (r 9.76(4)) and exhibit notes |
| `memorandum-of-counsel` | Memorandum of counsel (or joint memorandum) | `title` naming the party (or "Joint memorandum of counsel"); `signature` (a list for a joint memorandum) | The filer's content. Joint memoranda are expected on the Commercial List (PN 16(f)) and with a Proceeding Timeline (PN para 10) |
| `synopsis-of-argument` | Synopsis of argument on a defended interlocutory application | `title` "Synopsis of argument for the <party>"; `next_event` (the hearing) | Applicant: the general nature of the case, a chronology of the material facts, the principal submissions (r 7.39(3)), together not more than 10 pages (r 7.39(4); the check allows the cover sheet plus 10), with a paginated set of documents and a list of authorities. Respondent: r 7.39(6) |

## Court of Appeal (`nzca`, `courts/new-zealand/court-of-appeal/…`)

The heading is the court's name in English and te reo Māori with each party's name and "Appellant" or "Respondent"
(CAR r 9(1)); every line 12 point or larger (r 9(2)).

| Folder | Document | Header must have | Content must have |
|---|---|---|---|
| `notice-of-appeal` | Notice of appeal (form 2) | `file_number`; `parties`; `signature` of the appellant or its lawyer (r 30(1A)); `signature_date_label: "Date:"` | The decision appealed against (court, date, citation) and any part of it appealed (r 31(4)); the specific grounds; the judgment sought; the legal aid statement; the appellant's address for service (form 2) |
| `synopsis-of-argument` | Written synopsis of argument on appeal | `title` "Synopsis of argument for the <party>"; `foot`; `signature` | Not more than 25 pages including appendices (r 40E(3)(a); the Registrar rejects a longer one); a complete, self-contained account of the submissions, with headings, numbered paragraphs and pinpoint footnotes; costs and the appeal's classification for costs (standard or complex, band A or B: CAR r 53B; Civil Appeals PN 2022 paras 4, 5); a chronology of key dates if appropriate, rarely over 2 pages (r 40E(3)(d); PN 4(f)), as an appendix after `[signature]` |

## Supreme Court (`nzsc`, `courts/new-zealand/supreme-court/…`)

The heading is the court's name in English and te reo Māori with each party's name and "Applicant", "Appellant" or
"Respondent" (SCR r 8(1)); every line 12 point or larger at 1.5 line spacing or more (r 8(2)).

| Folder | Document | Header must have | Content must have |
|---|---|---|---|
| `application-for-leave` | Notice of application for leave to bring a civil appeal (form 1) | `to: [the Registrar of the Supreme Court]`; `signature` (applicant or its lawyer); `signature_date_label: "Dated this"` | The decision (case name, court, number, date) and any part appealed (r 15(2)); the specific grounds; why leave should be given by reference to s 74 of the Senior Courts Act 2016; the judgment sought (r 15(1)); the address for service (form 1) |
| `submissions-on-leave` | Written submissions on a leave application | `title` "Submissions for the applicant" (or respondent); `subtitle` | Not more than 10 pages (r 20(1)); a narrative of the relevant facts, the points of law, the decision appealed against, and why leave should be given under s 74 (r 20(2)); counsel's preferred hearing dates if leave is given (r 20(4)) |
| `submissions` | Written submissions on an appeal | `title` "Submissions for the <party>"; `certificate`: counsel's certificate that, having made appropriate inquiries, to the best of their knowledge the submissions are suitable for publication (no suppressed information) (Submissions PN 2023 para 6(2)); the template will not render without it | A table of contents (generated); a summary of the argument, a narrative of facts, the submissions, and the relief sought with any costs order (r 36(1)); not more than 30 pages excluding the table of contents (r 36(2)); a list of authorities and a chronology alongside (r 36(2AAA)) |

## District Court (`nzdc`, `courts/new-zealand/district-court/…`)

| Folder | Document | Header must have | Content must have |
|---|---|---|---|
| `statement-of-claim` | Statement of claim | `place` (the registry: its te reo Māori name comes from DCR forms 1 and 2), `file_number`, each party's `names`, `description` and `role` (r 5.14); `title` "Statement of claim of the plaintiff"; `foot`; `signature`; `address_for_service` (r 5.47) | As the High Court statement of claim, under DCR rr 5.29 and 5.30. File it with a notice of proceeding (r 5.25) |
| `notice-of-proceeding` | Notice of proceeding (form 1) | As the statement of claim; `signature` of the plaintiff or its solicitor (r 5.26(1)(a)) | The words of form 1, including its Information for defendant(s); 25 working days to file a defence (30 if served outside New Zealand) |
