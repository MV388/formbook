# High Court: affidavit

Sworn or affirmed evidence: the deponent's opening line, numbered paragraphs, the jurat with the last paragraph kept on its page, and one exhibit note page per exhibit (`deponent`, `oath`, `jurat`, `exhibits` in the header).

> **Not verified.** The layout follows New Zealand practice; the numbers and standing words have not yet been
> checked against the rule text. See [../rules.md](../rules.md) and [the New Zealand README](../../README.md).

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-affidavit-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-affidavit-2.typst.pdf` | Its render (5 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-affidavit.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc affidavit ./my-affidavit.md      # start from the sample; replace every party, fact and citation
just build nzhc affidavit ./my-affidavit.md    # -> ./my-affidavit.pdf; then look at every page
```
