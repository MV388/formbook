# High Court: statement of claim

The document that starts a proceeding (r 5.25): the heading in form G 1 with each party's place of residence and occupation (r 5.11), a cover sheet carrying only what r 5.10 allows, numbered paragraphs, the relief after each cause of action as a lettered `1)` list (r 5.27), interest with its basis and rate (r 5.26(c)), signature, and the form G 10 memorandum (r 5.44). File it with a [notice of proceeding](../notice-of-proceeding).

> **Checked against the High Court Rules 2016** (version as at 4 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). The rules set no typeface, size or spacing; those are conventions.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-statement-of-claim-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-statement-of-claim-2.typst.pdf` | Its render (5 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-statement-of-claim.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc statement-of-claim ./my-statement-of-claim.md      # start from the sample; replace every party, fact and citation
just build nzhc statement-of-claim ./my-statement-of-claim.md    # -> ./my-statement-of-claim.pdf; then look at every page
```
