# New Zealand

Templates for documents filed in New Zealand courts. Write the document in markdown with a short YAML header;
get an A4 PDF set out the way New Zealand court documents are set out: a cover sheet with the court's name in
English and te reo Māori, the file number, the title of the proceeding (BETWEEN / AND), the description of the
document and the solicitor's and counsel's details at its foot; consecutively numbered paragraphs; and the
closing blocks the document needs (signature, address-for-service memorandum, jurat, exhibit notes).

> **Status.**
> - **High Court: checked against the High Court Rules 2016** (version as at 4 September 2026) on 2026-12-02:
>   A4, the quarter-width left margin, the unnumbered cover sheet with numbering from 1 after it, what the
>   cover sheet carries (rr 5.7 to 5.16, form G 1), the first-document memorandum in the words of form G 10,
>   interlocutory applications (form G 31), the synopsis of argument (r 7.39), affidavits (rr 9.76, 9.77) and
>   the notice of proceeding (forms G 2, G 3). The rules set no typeface, type size or line spacing; those are
>   the template's conventions. Not yet checked: the High Court's practice notes, and the words of oaths and
>   affirmations (Oaths and Declarations Act 1957). See [high-court/rules.md](high-court/rules.md).
> - **Court of Appeal, Supreme Court and District Court: not verified.** Their own rules have not been read.
>   They use the High Court's margin and page numbering as a conservative stand-in; each `rules.md` marks every
>   row unverified.
> - There is no real filed example in any `usage/` folder yet; every sample is fictional. The repo's tracker
>   labels these courts "up for review" because its machine checks pass; that means only that the PDFs are A4,
>   within the template's margins, 12 pt, fonts embedded, with no text dropped.

## Courts and document types

| Court | Alias | Document types |
|---|---|---|
| [Supreme Court](supreme-court) (Te Kōti Mana Nui o Aotearoa) | `nzsc` | `application-for-leave`, `submissions` |
| [Court of Appeal](court-of-appeal) (Te Kōti Pīra o Aotearoa) | `nzca` | `submissions` |
| [High Court](high-court) (Te Kōti Matua o Aotearoa) | `nzhc` | `statement-of-claim`, `notice-of-proceeding`, `statement-of-defence`, `interlocutory-application`, `affidavit`, `memorandum-of-counsel`, `synopsis-of-argument` |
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
| `parties` | all | A list of `{names: [NAME, ...], description: ..., role: Plaintiff}`. The first is labelled BETWEEN, the rest AND; set `label:` to change one. Names print in capitals. `description` is the place of residence and occupation a statement of claim must give (HCR r 5.11(1)(g)); leave it out in other documents (r 5.13). |
| `title` | all | The description of the document, with words saying which party files it (HCR r 5.8): `Statement of claim of the plaintiff`. Printed in capitals. |
| `subtitle` | all | A second line under the title: `in support of application for summary judgment`. |
| `date`, `date_label` | all | The date under the title, after `date_label` (default `Dated`; an affidavit uses `Sworn` or `Affirmed`); not printed on a High Court originating document or interlocutory application (HCR r 5.10). Also the date of the signature block unless `signature_date` is set. |
| `next_event`, `judge` | all | "Next event date: ..." and "Judicial officer: ..." under the title (HCR r 5.10(1)(a)(iii), (iv)). |
| `cover_lines` | all but High Court originating documents and applications | Further centred lines under the date, e.g. `"Hearing: 8 June 2027"`. |
| `certificate` | all | Boxed text on the first page, e.g. a certificate that submissions are suitable for publication. |
| `foot` | all | The details at the foot of the first page: a list of `{label: Solicitor acting, lines: [...]}`, one column each. |
| `signature` | all but affidavits | `{name: R Tane KC, role: Counsel for the plaintiff}`, or a list of them side by side; the name prints under the signature line (HCR r 5.6). Preceded by `Dated <date>` (`signature_date_label: "Date:"` changes the word; `signature_dated: false` drops the line). |
| `address_for_service` | first document a party files | The memorandum at the end (HCR r 5.44), in the words of form G 10: `{party: the plaintiff, solicitor, firm, address, po_box, dx, fax, email}`. Without `solicitor` it is filed by the party in person (Statement A); with `agent` and `postal_address`, Statement C. |
| `to` | applications | `[the Registrar of the High Court at Auckland, the defendant]`: printed as forms G 31 and G 32 set them out, "To the Registrar ..." then "and" / "To the defendant". |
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
and mirrored in its `eval.yaml` for the checks. Rule numbers are the High Court Rules 2016 (HCR).

- A4 (r 5.3). Left margin one-quarter of the page width, 52.5 mm (r 5.5); right, top and bottom 25 mm (no rule).
- 12 pt Liberation Serif (Times New Roman metrics), footnotes 10 pt, 1.5 line spacing in the body and single in
  quotations, headings, the cover sheet and closing blocks, justified: none of these is set by a rule.
- The first page is the cover sheet and is not numbered; the page after it is numbered 1 (r 5.7). The
  description sits immediately below the heading (r 5.8), with space left before the solicitor's and counsel's
  details at the foot (rr 5.10, 5.16).
- Every `1.` paragraph is numbered consecutively from 1 through the document (r 5.14).
- Affidavits: the last paragraph is kept on the jurat's page; initials boxes on each page before it (r 9.76(4));
  one exhibit note page per exhibit (r 9.77).

## Te reo Māori court names

| Court | English heading | Te reo Māori heading |
|---|---|---|
| Supreme Court | IN THE SUPREME COURT OF NEW ZEALAND | I TE KŌTI MANA NUI O AOTEAROA |
| Court of Appeal | IN THE COURT OF APPEAL OF NEW ZEALAND | I TE KŌTI PĪRA O AOTEAROA |
| High Court | IN THE HIGH COURT OF NEW ZEALAND / <REGISTRY> REGISTRY | I TE KŌTI MATUA O AOTEAROA / <NAME> ROHE |
| District Court | IN THE DISTRICT COURT AT <PLACE> | I TE KŌTI-Ā-ROHE KI <NAME> |

The High Court's heading and its 19 registries in both languages are those of HCR form G 1, which r 5.11
requires: Auckland Tāmaki Makaurau, Blenheim Te Waiharakeke, Christchurch Ōtautahi, Dunedin Ōtepoti, Gisborne
Tūranganui-a-Kiwa, Greymouth Māwhera, Hamilton Kirikiriroa, Invercargill Waihōpai, Masterton Whakaoriori,
Napier Ahuriri, Nelson Whakatū, New Plymouth Ngāmotu, Palmerston North Te Papaioea, Rotorua Te
Rotorua-nui-a-Kahumatamomoe, Tauranga Tauranga Moana, Timaru Te Tihi-o-Maru, Wellington Te Whanganui-a-Tara,
Whanganui Whanganui, Whangārei Whangārei-terenga-parāoa. The District Court uses the same table for its places
until its own names are checked (`place_mi:` overrides one). The Supreme Court, Court of Appeal and District
Court headings are not yet checked against those courts' rules.

## What is still to verify

1. **Court of Appeal, Supreme Court, District Court**: their own rules on the form of documents (the Court of
   Appeal (Civil) Rules 2005, the Supreme Court Rules 2004, the District Court Rules 2014) and practice notes:
   margins, page numbering, cover sheet, headings, page or word limits, and whether submissions need a
   publication certificate. Change `typst/params.typ` and `eval.yaml` together, then each `rules.md`.
2. **High Court practice notes**: anything they add for memoranda, submissions or electronic filing.
3. **Oaths and Declarations Act 1957**: the words of the oath or affirmation and of the jurat.
4. **Real filed examples** for `usage/` (`FILED-EXAMPLE-<doctype>.pdf` with `SOURCE.md`): the Supreme Court
   publishes submissions in some cases, and litigants in public-interest cases often publish their pleadings.

## For maintainers

- `fb check <doc folder>` runs the repo's default gates with the court's `eval.yaml` (A4, its margins); a doc
  folder's own `eval.yaml` adds to it (`high-court/synopsis-of-argument` sets the r 7.39(4) page limit). All
  eleven folders pass.
- `fb lint rules` reports the Court of Appeal, Supreme Court and District Court `rules.md` files as undated
  until someone verifies them and adds the `Verified against ... on YYYY-MM-DD` line; the High Court's passes.
- Only the typst engine is built; the latex and docx engines are not.
