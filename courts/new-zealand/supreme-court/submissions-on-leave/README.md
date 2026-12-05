# Supreme Court: submissions on leave application

Written submissions in support of (or in response to) an application for leave (r 20): not more than 10 pages (`eval.yaml`: `page_limit: 10`), setting out the facts, the points of law, the decision appealed against, why leave should be given, and counsel's preferred hearing dates.

> **Checked against the Supreme Court Rules 2004** (version as at 14 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). And against its practice notes: the Supreme Court Submissions Practice Note 2023, the Civil Electronic Document Practice Note 2020 and the Senior Courts Civil Electronic Document Protocol 2019.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-submissions-on-leave-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-submissions-on-leave-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-submissions-on-leave.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzsc submissions-on-leave ./my-submissions-on-leave.md      # start from the sample; replace every party, fact and citation
just build nzsc submissions-on-leave ./my-submissions-on-leave.md    # -> ./my-submissions-on-leave.pdf; then look at every page
```
