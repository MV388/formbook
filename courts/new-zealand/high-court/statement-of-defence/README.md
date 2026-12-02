# High Court: statement of defence

A defendant's answer to the statement of claim, paragraph by paragraph (admits, denies, does not know), with any affirmative defence, signature and address-for-service memorandum.

> **Not verified.** The layout follows New Zealand practice; the numbers and standing words have not yet been
> checked against the rule text. See [../rules.md](../rules.md) and [the New Zealand README](../../README.md).

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-statement-of-defence-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-statement-of-defence-2.typst.pdf` | Its render (4 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-statement-of-defence.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc statement-of-defence ./my-statement-of-defence.md      # start from the sample; replace every party, fact and citation
just build nzhc statement-of-defence ./my-statement-of-defence.md    # -> ./my-statement-of-defence.pdf; then look at every page
```
