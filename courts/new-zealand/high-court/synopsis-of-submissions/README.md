# High Court: synopsis of submissions

Written submissions for a hearing: "May it please the Court", headed sections, numbered paragraphs, footnoted citations, counsel's signature.

> **Not verified.** The layout follows New Zealand practice; the numbers and standing words have not yet been
> checked against the rule text. See [../rules.md](../rules.md) and [the New Zealand README](../../README.md).

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-synopsis-of-submissions-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-synopsis-of-submissions-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-synopsis-of-submissions.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc synopsis-of-submissions ./my-synopsis-of-submissions.md      # start from the sample; replace every party, fact and citation
just build nzhc synopsis-of-submissions ./my-synopsis-of-submissions.md    # -> ./my-synopsis-of-submissions.pdf; then look at every page
```
