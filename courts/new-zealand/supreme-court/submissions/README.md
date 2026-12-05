# Supreme Court: submissions on appeal

Written submissions on an appeal (r 36): a generated table of contents, then a summary of argument, a narrative of facts, the submissions and the relief sought with costs; not more than 30 pages excluding the table of contents (`eval.yaml`: `page_limit: 31`); with a list of authorities and a chronology alongside. The cover carries counsel's certificate that the submissions are suitable for publication, without which the template will not render (Supreme Court Submissions Practice Note 2023 para 6(2)).

> **Checked against the Supreme Court Rules 2004** (version as at 14 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). And against its practice notes: the Supreme Court Submissions Practice Note 2023, the Civil Electronic Document Practice Note 2020 and the Senior Courts Civil Electronic Document Protocol 2019.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-submissions-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-submissions-2.typst.pdf` | Its render (5 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-submissions.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzsc submissions ./my-submissions.md      # start from the sample; replace every party, fact and citation
just build nzsc submissions ./my-submissions.md    # -> ./my-submissions.pdf; then look at every page
```
