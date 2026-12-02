# High Court: interlocutory application on notice

Addressed to the Registrar and the other parties (`to:`): the orders sought, the grounds of each, the rules relied on and the supporting affidavits, signed; a schedule after the signature (`[signature]` marker, then a lettered `1)` list).

> **Not verified.** The layout follows New Zealand practice; the numbers and standing words have not yet been
> checked against the rule text. See [../rules.md](../rules.md) and [the New Zealand README](../../README.md).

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
