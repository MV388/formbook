---
name: formbook-nz
description: Turn a lawyer's draft (an unformatted Word .docx, or plain text) into a New Zealand court document that meets the court's rules for its form, and prove it. High Court, Court of Appeal, Supreme Court and District Court submissions and synopses, statements of claim and defence, notices of proceeding and appeal, interlocutory and leave applications, affidavits and memoranda of counsel. Renders an A4 PDF with the formbook repo's New Zealand templates, runs the repo's checks, proves no word of the draft was lost, and writes a compliance report citing the rule for every requirement. Use when asked to format, finalise, tidy up or make compliant a New Zealand court filing, or to turn a Word draft into one.
---

# formbook-nz: Word draft to a compliant New Zealand court document

The templates in `courts/new-zealand/` set out each document as the court's rules and practice notes require
(each court's `rules.md` cites the rule for every requirement). You supply the words: the lawyer's draft. Your job
is to move those words into the template's markdown without changing them, render, check, and report.

What this guarantees, when every step below passes: the document's **form** meets every requirement in the court's
`rules.md` (page, type, margins, cover sheet, heading, numbering, length, certificates, closing blocks), and the
PDF holds **every word** of the draft. What it does not: the law, the facts, the citations, or whether anything is
suppressed. Those stay with counsel, and the report says which items they must confirm. Never call a document
compliant while a check fails or a required detail is missing.

## Setup (once per machine)

Work in a checkout of the formbook fork that has `courts/new-zealand/` (branch `nz` of
https://github.com/MV388/formbook), from its root:

```sh
bash tools/bootstrap.sh            # no root needed: typst, poppler, pandoc, gawk, unzip, ... (needs cargo for tools/fb)
export PATH="$HOME/.local/share/formbook/env/bin:$PATH"
```

Use `work/` (any scratch folder outside `courts/`) for the draft and outputs. Run every command from the checkout root.
To confirm the skill works on this machine, run its tests (2 Word drafts end to end, and 2 cases that must fail):
`sh skills/formbook-nz/tests/run.sh` must print `TESTS OK`.

## 1. Identify the court and the document

From the draft's heading and title, pick the folder in [reference/doc-types.md](reference/doc-types.md): for example
"IN THE SUPREME COURT … SUBMISSIONS FOR THE APPELLANT" is `courts/new-zealand/supreme-court/submissions`. Read that
row: it lists what the document must contain and the rules behind it. If no folder fits (a brief of evidence, a
notice of opposition, a criminal document), say so and stop: do not force the draft into another template.

## 2. Convert the draft

```sh
sh skills/formbook-nz/scripts/docx-to-md.sh draft.docx work/
```

It writes `work/source.md` (markdown, Word footnotes kept as `[^1]`) and `work/source.txt` (the reference for step
5). It stops on tracked changes (ask the user to accept or reject them) and notes comments and images. Read all of
`work/source.md`. For a text draft, save it as `work/source.txt` and work from that.

pandoc's markdown is a starting point, not the answer: typed paragraph numbers come out escaped (`12\.`), Word's
automatic numbering comes out as lists, and sub-paragraphs typed "(a)", "(b)" often come out as top-level `1)`
items. Read them in context: sub-paragraphs of a numbered paragraph are nested `1.` items under it (step 3), and
only relief, orders sought or a schedule's items stay `1)`.

## 3. Write `work/filing.md`

Start from the template's sample, then replace all of it (every party, fact and name in the sample is fictional):

```sh
cp courts/new-zealand/<court>/<doctype>/usage/INPUT-<doctype>-2.md work/filing.md
```

**Header (YAML).** Move the draft's heading and counsel details into the fields of the
[markdown contract](../../courts/new-zealand/README.md#the-markdown-contract): `file_number`, `registry` (High Court)
or `place` (District Court), `parties` (names in the draft's spelling, each with its `role`; in a statement of claim
also `description`, residence and occupation), `title`, `date`, `foot` (in the High Court and District Court the
solicitor or firm filing it, with the name and telephone of the person dealing, any PO box or DX, and email, as HCR
r 5.16 / DCR r 5.19 require; counsel's details as the draft gives them), `signature`, a line the draft prints under
the title (such as "Hearing: …") as `cover_lines` where the cover sheet allows it, and what the document type needs (`address_for_service`, `to`, `deponent`/`oath`/`jurat`,
`certificate`, `next_event`, `judge`). Remove the heading, title block and counsel details from the body: the
template prints them.

**Body.** Keep the author's words, order and paragraphing. Change only the markup:

| In the draft | In `filing.md` |
|---|---|
| a numbered paragraph ("12. The appellant…", typed or Word-numbered) | `1. The appellant…` (every paragraph `1.`; the template numbers them through the document) |
| sub-paragraphs (a), (b) / (i), (ii) | the same, as `1.` items indented 3 spaces under their paragraph (the template letters them) |
| relief claimed, orders sought, a schedule's items lettered (a), (b) outside the paragraph numbering | `1) text` items |
| a heading (bold or capitalised line) | `# Heading`; a sub-heading `## Heading` |
| an indented quotation | `> text`, indented under its paragraph if it belongs to one |
| a footnote | `text[^1]` and `[^1]: note` (pandoc already wrote them so) |
| a table | a pipe table |
| "May it please the Court", other unnumbered lines | a plain paragraph |
| the signature block, "Dated …", "Counsel for …" | nothing in the body: `signature:` and `date:` in the header; `[signature]` on its own line only where the signature must come before a schedule or appendix |

**Paragraph numbers and cross-references.** The template numbers paragraphs 1, 2, 3 … through the document, so a
draft whose typed numbers skip or repeat a number (check every one) comes out numbered differently. Then every
internal cross-reference to a paragraph ("at [12] below", "paragraph 12", "[12]–[14]") must be changed to the
new number of the paragraph it meant: find them all (search `source.md` for `[` followed by a number, and for
"para"), fix each, and list each in the report as `CHANGED`. Pinpoints into other documents (a judgment "at [41]",
an affidavit "at [9]") are not internal: leave them.

Only the rules may change a word, and every change goes in the report (step 7):

- **numbers in figures** (High Court r 5.15, District Court r 5.18): "six weeks" becomes "6 weeks", "twelve-month"
  "12-month"; ordinals ("first defendant") stay in words, as the rules themselves write them;
- **every paragraph numbered** (High Court r 5.14, District Court r 5.17): an unnumbered paragraph of substance (a
  closing sentence about the bundle included) becomes a numbered one; this changes markup, not words, but say so in
  the report. A salutation ("May it please the Court") stays unnumbered, as is usual;
- **the description names the filing party** (High Court r 5.8, District Court r 5.11): "Statement of claim" becomes
  "Statement of claim of the plaintiff";
- **Supreme Court appeal submissions** need counsel's publication certificate (Submissions Practice Note 2023 para
  6(2)). If the draft has none, add the practice note's wording (in the sample) and flag it: it is counsel's
  statement, made after inquiry, and only counsel can confirm it.

**Never invent** a file number, registry, party detail, date, counsel's name, telephone, email or address for
service. If the draft lacks one that the document needs, ask the user for it before rendering.

## 4. Render and check

```sh
sh skills/formbook-nz/scripts/check-filing.sh courts/new-zealand/<court>/<doctype> work/filing.md work/out
```

This renders `work/out/filing.pdf` and runs the repo's checks on it: A4, margins, type size, fonts embedded, no
overlapping lines, the cover sheet and page numbering, the page limit, and that every markdown block is in the PDF
in order. It must end `RESULT: <n> checks passed, 0 failed`. It then measures the smallest type and the smallest
line pitch anywhere in the PDF (`measure.sh`): in the Supreme Court (every document, SCR r 8(2)) these must read at
least 12.0 pt and 20.7 pt (1.5 lines at 12 pt); in the Court of Appeal at least 12.0 pt (CAR r 9(2)), and for a
synopsis also 20.7 pt (r 40E(3)(b)). The High Court and District Court set neither. A template error names the missing or wrong header
field: fix `filing.md`, never the template. If the page limit fails, tell the user how far over it is: do not
shrink type, spacing or margins, and do not cut the author's text yourself.

## 5. Prove nothing was lost

```sh
sh skills/formbook-nz/scripts/content-diff.sh work/source.txt work/out/filing.pdf
```

It must end `RESULT: CONTENT PASS`: every word of the draft is in the PDF. A missing word means step 3 dropped or
changed text: the report prints the passage; fix it. The only words you may let go are those a rule made you
change in step 3: name each, once per occurrence, after `--allow` (`… filing.pdf --allow three seven twelve
twelve`), and list each in the report as `CHANGED`. Never use `--allow` for a word you lost by mistake.

## 6. Look at every page

```sh
pdftoppm -r 70 -png work/out/filing.pdf work/out/page
```

Open every image, not only page 1. Check: the cover sheet (court name in English and te reo Māori, file number,
parties and roles, description, date or next event date, certificate, solicitor's and counsel's details at the
foot); page numbers (cover unnumbered, then 1); paragraph numbering continuous across headings; sub-paragraphs and
lettered lists; quotations indented; footnotes on the page that cites them; tables; the signature, address-for-
service memorandum or jurat at the end; no blank or near-empty pages a reader would query. Fix and re-run steps 4 to
6 until every page is right.

## 7. Report

Write `work/out/compliance.md`:

1. The two machine results: the `RESULT` line of step 4 and of step 5.
2. A table with a row for every requirement in the court's `rules.md` that applies to this document type (its FORM
   rows, its COVER or HEAD rows, and the CONT rows for this document), each with: the requirement ID, the rule
   (as cited there), and the status:
   - `MET (template)`: set by the template and confirmed by a check (name the check, e.g. DEF-FORM-001) or by your
     page review;
   - `MET (content)`: the draft meets it; say where (e.g. "relief at [14]");
   - `CHANGED`: a word changed to meet it; quote before and after;
   - `COUNSEL`: only counsel can confirm it (the certificate, the facts, the citations, suppression, the content
     of an affidavit); say what to confirm.
3. Anything left over: a field you had to ask for, a gap the README names (casebook hyperlinks are not made).

Call the document compliant only if both machine results pass, no row is unmet, and nothing was invented; say that
the `COUNSEL` rows are for counsel to confirm before filing.

## 8. Hand over

Give the user `work/out/filing.pdf`, `work/filing.md` (to edit and re-render) and `work/out/compliance.md`, and say
how the document is filed: High Court pleadings and affidavits in hard copy (HCPN 2019/1); appeal synopses and
submissions electronically as searchable PDF with a hard copy (Court of Appeal and Supreme Court electronic
document practice notes); cross-references like `[[301.0158]]` to be hyperlinked to the casebook in a PDF editor.
