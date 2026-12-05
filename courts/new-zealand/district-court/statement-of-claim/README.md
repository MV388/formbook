# District Court: statement of claim

The document that starts a civil proceeding: the registry in English and te reo Māori and each party's place of residence and occupation in the heading (r 5.14, form 2), a cover sheet carrying only what r 5.13 allows, numbered paragraphs, the relief as a lettered `1)` list (r 5.30), interest with its basis and rate (r 5.29), signature, and the form 12 memorandum (r 5.47). File it with a [notice of proceeding](../notice-of-proceeding).

> **Checked against the District Court Rules 2014** (version as at 23 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). The District Court has no current practice note on the form of civil documents.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-statement-of-claim-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-statement-of-claim-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-statement-of-claim.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzdc statement-of-claim ./my-statement-of-claim.md      # start from the sample; replace every party, fact and citation
just build nzdc statement-of-claim ./my-statement-of-claim.md    # -> ./my-statement-of-claim.pdf; then look at every page
```
