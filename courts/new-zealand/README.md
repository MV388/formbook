# New Zealand

Templates for documents filed in New Zealand courts. Write the document in markdown with a short YAML header;
get an A4 PDF set out the way New Zealand court documents are set out: a cover sheet with the court's name in
English and te reo Māori, the file number, the title of the proceeding (BETWEEN / AND), the description of the
document and the solicitor's and counsel's details at its foot; consecutively numbered paragraphs; and the
closing blocks the document needs (signature, address-for-service memorandum, jurat, exhibit notes).

> **Status: checked against each court's rules and practice notes** (rules 2026-12-02; District Court, Oaths Act
> and practice notes 2026-12-05; every requirement and its source are in the court's `rules.md`):
> - **High Court**: High Court Rules 2016, version as at 4 September 2026.
> - **Court of Appeal**: Court of Appeal (Civil) Rules 2005, version as at 1 September 2024.
> - **Supreme Court**: Supreme Court Rules 2004, version as at 14 September 2026.
> - **District Court**: District Court Rules 2014, version as at 23 September 2026.
> - **Affidavits**: the Oaths and Declarations Act 1957, version as at 27 November 2025 (the words of an
>   affirmation and its jurat, s 4(3)).
> - **Practice notes** current on 2026-12-05: the Senior Courts Civil Electronic Document Protocol 2019; the High
>   Court's HCPN 2019/1, Proceeding Timeline and Commercial List notes; the Court of Appeal's Civil Appeals
>   Practice Note 2022 and Electronic Document Practice Note 2019; the Supreme Court Submissions Practice Note
>   2023 and Civil Electronic Document Practice Note 2020. The District Court has none on the form of civil
>   documents.
>
> Where the rules set
> nothing (typeface; in the High Court and District Court, type size and line spacing), the template's choice is
> a convention and says so. There is no real filed example in any `usage/` folder yet; every sample is fictional.

## Courts and document types

| Court | Alias | Document types |
|---|---|---|
| [Supreme Court](supreme-court) (Te Kōti Mana Nui o Aotearoa) | `nzsc` | `application-for-leave`, `submissions-on-leave`, `submissions` |
| [Court of Appeal](court-of-appeal) (Te Kōti Pīra o Aotearoa) | `nzca` | `notice-of-appeal`, `synopsis-of-argument` |
| [High Court](high-court) (Te Kōti Matua o Aotearoa) | `nzhc` | `statement-of-claim`, `notice-of-proceeding`, `statement-of-defence`, `interlocutory-application`, `affidavit`, `memorandum-of-counsel`, `synopsis-of-argument` |
| [District Court](district-court) (Te Kōti-ā-Rohe) | `nzdc` | `statement-of-claim`, `notice-of-proceeding` |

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

**With an agent.** The `formbook-nz` skill ([skills/formbook-nz/SKILL.md](../../skills/formbook-nz/SKILL.md); install
with `sh skills/install.sh ~/.claude/skills`) does all of this from a lawyer's draft: give Claude Code an unformatted
Word document and ask for a compliant filing. It converts the draft, fills the template, renders and checks the PDF,
proves every word of the draft is in it, and writes a compliance report citing the rule for each requirement.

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
| `certificate` | all but High Court and District Court originating documents and applications | Boxed text on the first page: the certificate that submissions are suitable for publication, required on Supreme Court appeal submissions, chronologies and outlines (Supreme Court Submissions Practice Note 2023 para 6(2); `submissions` will not render without it; `certificate: false` where the Court has directed otherwise). Not required in the other courts. |
| `toc` | all | `true` adds a table of contents after the cover sheet (always on in Supreme Court `submissions`, r 36(1)). |
| `foot` | all | The details at the foot of the first page: a list of `{label: Solicitor acting, lines: [...]}`, one column each. |
| `signature` | all but affidavits | `{name: R Tane KC, role: Counsel for the plaintiff}`, or a list of them side by side; the name prints under the signature line (HCR r 5.6). Preceded by `Dated <date>` (`signature_date_label: "Date:"` changes the word; `signature_dated: false` drops the line). |
| `address_for_service` | first document a party files | The memorandum at the end (HCR r 5.44), in the words of form G 10: `{party: the plaintiff, solicitor, firm, address, po_box, dx, fax, email}`. Without `solicitor` it is filed by the party in person (Statement A); with `agent` and `postal_address`, Statement C. |
| `to` | applications | `[the Registrar of the High Court at Auckland, the defendant]`: printed as forms G 31 and G 32 set them out, "To the Registrar ..." then "and" / "To the defendant". |
| `deponent`, `oath`, `jurat`, `exhibits` | affidavits | `deponent: {name, of, occupation}`; `oath: swear` (default) or `oath: affirm` (prints the statutory "solemnly and sincerely affirm" and the jurat "Affirmed at ... before me.", Oaths and Declarations Act 1957 s 4(3)); `jurat: {place, when: "this 2nd day of March 2027", before}`; `exhibits: [{mark: MH-1, description}]`, one exhibit note page each. |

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
and mirrored in its `eval.yaml` for the checks. HCR = High Court Rules 2016, CAR = Court of Appeal (Civil) Rules
2005, SCR = Supreme Court Rules 2004, DCR = District Court Rules 2014.

| | High Court | Court of Appeal | Supreme Court | District Court |
|---|---|---|---|---|
| Paper | A4 (HCR r 5.3) | A4 (convention) | A4 (convention) | A4 (DCR r 5.6) |
| Left margin | 52.5 mm, a quarter of the width (HCR r 5.5) | same (CAR r 9(3)) | same (SCR r 8(3)) | same (DCR r 5.8) |
| Other margins | 25 mm (convention) | 25 mm | 25 mm | 25 mm |
| Type | 12 pt, footnotes 10 pt (convention) | 12 pt throughout (CAR r 9(2)) | 12 pt throughout (SCR r 8(2)) | 12 pt, footnotes 10 pt (convention) |
| Spacing | 1.5 body (convention) | 1.5 throughout in a synopsis (CAR r 40E(3)(b)) | 1.5 throughout (SCR r 8(2)) | 1.5 body (convention) |
| Page numbers | cover unnumbered, then 1 (HCR r 5.7) | same (convention) | same (convention) | same (DCR r 5.10) |
| Cover sheet | restricted for originating documents and applications (HCR r 5.10) | | | restricted (DCR r 5.13) |
| Length limits | synopsis of argument 10 pages (HCR r 7.39) | synopsis 25 pages (CAR r 40E) | leave submissions 10 pages (SCR r 20); appeal submissions 30 pages excluding contents (SCR r 36) | |

Every `1.` paragraph is numbered consecutively from 1 (HCR r 5.14, DCR r 5.17). Affidavits keep the last
paragraph on the jurat's page, put initials boxes on each page before it (HCR r 9.76(4)) and add an exhibit note
page per exhibit (HCR r 9.77). Supreme Court submissions get a generated table of contents (SCR r 36(1)).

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
Whanganui Whanganui, Whangārei Whangārei-terenga-parāoa. The District Court's 58 registries in both languages are
those of District Court Rules forms 1 and 2, which r 5.14(1)(b) requires (`dc-place-names-mi` in the library;
`place_mi:` overrides one). The Court of Appeal and Supreme Court headings are those their rules set out (CAR
r 9(1), SCR r 8(1)). The District Court rules give no te reo Māori name for the court itself; "I te Kōti-ā-Rohe"
is as District Court judgments print it (see [district-court/rules.md](district-court/rules.md)).

## What is still to do

1. **Real filed examples** for `usage/` (`FILED-EXAMPLE-<doctype>.pdf` with `SOURCE.md`): the Supreme Court
   publishes submissions online (Supreme Court Submissions Practice Note 2023 para 3), and litigants in
   public-interest cases often publish their pleadings.
2. **Hyperlinked cross-references**: the electronic document protocol asks that cross-references to the casebook,
   written like [[301.0158]], be hyperlinked to the document. The templates print the reference but do not make
   the link; add it in a PDF editor.
3. **The High Court Proceeding Timeline** (general civil proceedings from 1 January 2026) is a Ministry of Justice
   template and is not built here.

## For maintainers

- `fb check <doc folder>` runs the repo's default gates with the court's `eval.yaml` (A4, its margins); a doc
  folder's own `eval.yaml` adds its page limit. All fourteen folders pass.
- `fb lint rules` passes all four `rules.md` files (each has its `Verified against ... on` line).
- Only the typst engine is built; the latex and docx engines are not.
