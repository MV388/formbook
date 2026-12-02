# New Zealand

Templates for documents filed in New Zealand courts. Write the document in markdown with a short YAML header;
get an A4 PDF set out the way New Zealand court documents are set out: the court's name in English and te reo
Māori, the file number, the title of the proceeding (BETWEEN / AND), the description of the document and its
date on the first page, the solicitor's and counsel's details at its foot, consecutively numbered paragraphs,
and the closing blocks the document needs (signature, address for service, jurat, exhibit notes).

> **Status: not verified. Check before you file.** The layout follows New Zealand practice, but no number
> in these templates (margins, type size, line spacing, page limits) and no standing wording (address for
> service, jurat, exhibit note, publication certificate) has yet been checked against the rule text. The
> session that built them could not reach legislation.govt.nz or courtsofnz.govt.nz. Each court's
> `rules.md` lists every requirement as **unverified**, with where the rule is expected to be. There is
> no real filed example in any `usage/` folder yet; every sample is fictional. The repo's tracker labels
> these courts "up for review" because its machine checks pass; for New Zealand that means only that the
> PDFs are A4, within the template's own margins, 12 pt, fonts embedded, with no text dropped.

## Courts and document types

| Court | Alias | Document types |
|---|---|---|
| [Supreme Court](supreme-court) (Te Kōti Mana Nui o Aotearoa) | `nzsc` | `application-for-leave`, `submissions` |
| [Court of Appeal](court-of-appeal) (Te Kōti Pīra o Aotearoa) | `nzca` | `submissions` |
| [High Court](high-court) (Te Kōti Matua o Aotearoa) | `nzhc` | `statement-of-claim`, `statement-of-defence`, `interlocutory-application`, `affidavit`, `memorandum-of-counsel`, `synopsis-of-submissions` |
| [District Court](district-court) (Te Kōti-ā-Rohe) | `nzdc` | `statement-of-claim` |

The aliases are the courts' medium-neutral citation abbreviations ([2026] NZHC 1).

## Use

Needs the toolchain in the top-level README (`sh tools/bootstrap.sh` on Linux installs typst 0.15.1 and poppler).

```sh
export PATH="$HOME/.local/share/formbook/env/bin:$PATH"
just find nzhc                                            # the High Court's document types
just new nzhc statement-of-claim ./claim.md               # start from the fictional sample
# edit ./claim.md: replace every party, fact, person and citation
just build nzhc statement-of-claim ./claim.md             # -> ./claim.pdf
```

Then look at every page of the PDF.

## The markdown contract

The same for every New Zealand document type. A file is a YAML header between `---` lines, then the body.

### Header (YAML)

| Field | Used by | What |
|---|---|---|
| `registry` | High Court | The registry, e.g. `Auckland`. Printed `AUCKLAND REGISTRY`, and in te reo Māori from the table below. |
| `registry_mi` | High Court | Te reo Māori name of the registry, if not in the table (or to override it). |
| `place`, `place_mi` | District Court | The court's place, e.g. `Hamilton`, and its te reo Māori name. |
| `file_number` | all | `CIV-2026-404-001234`, `CA456/2027`, `SC 45/2028`. Top right of the first page. |
| `te_reo` | all | `false` leaves out the te reo Māori court name. Default `true`. |
| `matters` | all | Lines before BETWEEN: a list of `{label: UNDER, text: the Judicial Review Procedure Act 2016}`. |
| `parties` | all | A list of `{names: [NAME, ...], role: Plaintiff}`. The first is labelled BETWEEN, the rest AND; set `label:` to change one. Names print in capitals. |
| `title` | all | The description of the document: `Statement of claim`. Printed in capitals. |
| `subtitle` | all | A second line under the title: `in support of application for summary judgment`. |
| `date`, `date_label` | all | The date under the title, after `date_label` (default `Dated`; an affidavit uses `Sworn` or `Affirmed`). Also the date of the signature block unless `signature_date` is set. |
| `cover_lines` | all | Further centred lines under the date: `"Judicial officer: Associate Judge X"`, `"Hearing: 8 June 2027"`. |
| `certificate` | all | Boxed text on the first page, e.g. a certificate that submissions are suitable for publication. |
| `foot` | all | The details at the foot of the first page: a list of `{label: Solicitor acting, lines: [...]}`, one column each. |
| `signature` | all but affidavits | `{name: R Tane KC / A Ngata, role: Counsel for the plaintiff}`, or a list of them side by side. Preceded by `Dated <date>` (`signature_dated: false` drops it). |
| `address_for_service` | first document a party files | `{filed_by, party, address, alternatives: [...]}`: the memorandum at the end naming who filed the document and the party's address for service. |
| `to` | applications | `[The Registrar of the High Court at Auckland, the defendant]`: printed `To:` / `And to:` before the body. |
| `deponent`, `oath`, `jurat`, `exhibits` | affidavits | `deponent: {name, of, occupation}`; `oath: swear` or `solemnly and sincerely affirm`; `jurat: {place, when: "this 2nd day of March 2027", before}`; `exhibits: [{mark: MH-1, description}]`, one exhibit note page each. |

### Body (markdown)

| Write | Get |
|---|---|
| `1. text` | A numbered paragraph. Write every number as `1.`: paragraphs are numbered consecutively through the whole document, across headings. |
| an indented `1. text` under a paragraph | Sub-paragraphs (a), (b); one level deeper (i), (ii). |
| `1) text` (a parenthesis) | A lettered list (a), (b), (c) that is **not** part of the paragraph numbering: the relief claimed, the orders sought, a schedule. |
| `> quoted text` | An indented, single-spaced quotation; indent it under a numbered paragraph to keep it inside that paragraph. |
| `text[^1]` and `[^1]: note` | A footnote. |
| `# Heading`, `## Heading` | Bold, then bold italic, unnumbered headings. |
| a pipe table | A ruled table (a timetable, a schedule of invoices). |
| `[signature]` on its own line | The signature block goes there instead of at the end (e.g. before a schedule). |
| `**May it please the Court:**` | An unnumbered paragraph: any paragraph not written as a list item. |

## What the templates set

All of it is in [lib/typst/nz/nz-doc.typ](../../lib/typst/nz/nz-doc.typ); each court's numbers are in its `typst/params.typ`
and mirrored in its `eval.yaml` for the checks.

- A4. Margins: left 45 mm, right, top and bottom 25 mm (unverified; chosen to exceed any likely rule).
- 12 pt Liberation Serif (Times New Roman metrics); footnotes 10 pt; 1.5 line spacing in the body, single in
  quotations, headings, the first page and closing blocks; justified.
- The first page is a front sheet; page numbers are centred at the foot from page 2.
- Affidavits: the last paragraph is kept on the jurat's page; one exhibit note page per exhibit.

## Te reo Māori court names

| Court | English heading | Te reo Māori heading |
|---|---|---|
| Supreme Court | IN THE SUPREME COURT OF NEW ZEALAND | I TE KŌTI MANA NUI O AOTEAROA |
| Court of Appeal | IN THE COURT OF APPEAL OF NEW ZEALAND | I TE KŌTI PĪRA O AOTEAROA |
| High Court | IN THE HIGH COURT OF NEW ZEALAND / <REGISTRY> REGISTRY | I TE KŌTI MATUA O AOTEAROA / <NAME> ROHE |
| District Court | IN THE DISTRICT COURT AT <PLACE> | I TE KŌTI-Ā-ROHE KI <NAME> |

Registry and place names the template knows (`place-names-mi` in the library; give `registry_mi:` or
`place_mi:` for any other, or to correct one): Auckland Tāmaki Makaurau, Wellington Te Whanganui-a-Tara,
Christchurch Ōtautahi, Hamilton Kirikiriroa, Tauranga Tauranga Moana, Rotorua Rotorua-nui-a-Kahumatamomoe,
Napier Ahuriri, Palmerston North Te Papaioea, Whanganui Whanganui, New Plymouth Ngāmotu, Nelson Whakatū,
Blenheim Waiharakeke, Dunedin Ōtepoti, Invercargill Waihōpai, Whangārei Whangārei-Terenga-Parāoa, Gisborne
Tūranganui-a-Kiwa, Masterton Whakaoriori, Timaru Te Tihi-o-Maru, Greymouth Māwhera. These are as the courts'
judgment headings print them, written from memory; **check each against a current judgment of that registry.**

## What to verify before relying on these templates

In each court's `rules.md` every row is marked unverified. In short:

1. Margins, minimum type size, line spacing and any named typeface (the rules on the form of documents in the
   High Court Rules 2016 Part 5, the Court of Appeal (Civil) Rules 2005, the Supreme Court Rules 2004, the
   District Court Rules 2014, and each court's practice notes). Change `typst/params.typ` and `eval.yaml` together.
2. What the first page must carry and where (the solicitor's and counsel's details at its foot).
3. The words of the address-for-service memorandum, the jurat and the exhibit note.
4. Whether the Court of Appeal and Supreme Court require a publication certificate on submissions, and its words.
5. Page or word limits for submissions and leave applications (then set `params.page_limit` in `eval.yaml`).
6. Whether the te reo Māori court name is required or only customary.
7. Real filed examples for `usage/` (`FILED-EXAMPLE-<doctype>.pdf` with `SOURCE.md`): the Supreme Court
   publishes submissions in some cases, and litigants in public-interest cases often publish their pleadings.

## For maintainers

- `fb check <doc folder>` runs the repo's default gates with the court's `eval.yaml` (A4, its margins). All
  ten folders pass (10 passed, 0 failed; the page-limit check skips until a limit is set).
- `fb lint rules` reports the four `rules.md` files as undated until someone verifies them and adds the
  `Verified against ... on YYYY-MM-DD` line.
- Only the typst engine is built; the latex and docx engines are not.
