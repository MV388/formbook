# Supreme Court: application for leave to appeal

Addressed to the Registrar and the respondent: the decision appealed against, the proposed grounds, and why it is necessary in the interests of justice for the Court to hear the appeal (Senior Courts Act 2016, s 74), signed.

> **Not verified.** The layout follows New Zealand practice; the numbers and standing words have not yet been
> checked against the rule text. See [../rules.md](../rules.md) and [the New Zealand README](../../README.md).

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-application-for-leave-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-application-for-leave-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-application-for-leave.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzsc application-for-leave ./my-application-for-leave.md      # start from the sample; replace every party, fact and citation
just build nzsc application-for-leave ./my-application-for-leave.md    # -> ./my-application-for-leave.pdf; then look at every page
```
