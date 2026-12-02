# High Court: interlocutory application on notice

Form G 31 (r 7.19): addressed to the Registrar and the parties to be served (`to:`), the orders sought, the grounds of each, and the rules or decisions relied on; signed; a schedule after the signature (`[signature]` marker, then a lettered `1)` list). The cover sheet carries only what r 5.10 allows.

> **Checked against the High Court Rules 2016** (version as at 4 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). The rules set no typeface, size or spacing; those are conventions.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-interlocutory-application-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-interlocutory-application-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-interlocutory-application.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc interlocutory-application ./my-interlocutory-application.md      # start from the sample; replace every party, fact and citation
just build nzhc interlocutory-application ./my-interlocutory-application.md    # -> ./my-interlocutory-application.pdf; then look at every page
```
