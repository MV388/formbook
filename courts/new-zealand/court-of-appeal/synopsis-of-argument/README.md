# Court of Appeal: synopsis of argument

The written synopsis of argument on a civil appeal (r 40E): not longer than 25 pages including appendices (`eval.yaml`: `page_limit: 25`), every line at 1.5 spacing and 12 point, with a chronology of key dates as an appendix after the signature (`[signature]` marker).

> **Checked against the Court of Appeal (Civil) Rules 2005** (version as at 1 September 2024); the rule for each feature is cited in [../rules.md](../rules.md). And against its practice notes: the Civil Appeals Practice Note 2022, the Electronic Document Practice Note 2019 and the Senior Courts Civil Electronic Document Protocol 2019.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-synopsis-of-argument-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-synopsis-of-argument-2.typst.pdf` | Its render (5 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-synopsis-of-argument.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzca synopsis-of-argument ./my-synopsis-of-argument.md      # start from the sample; replace every party, fact and citation
just build nzca synopsis-of-argument ./my-synopsis-of-argument.md    # -> ./my-synopsis-of-argument.pdf; then look at every page
```
