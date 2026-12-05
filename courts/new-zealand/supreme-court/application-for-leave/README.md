# Supreme Court: application for leave to appeal

Notice of application for leave to bring a civil appeal, in form 1 (rr 12, 15): addressed to the Registrar, identifying the decision, with the specific grounds, why leave should be given under s 74 of the Senior Courts Act 2016, the judgment sought, the date and signature, and the address for service. Every line 12 point at 1.5 spacing (r 8(2)).

> **Checked against the Supreme Court Rules 2004** (version as at 14 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). And against its practice notes: the Supreme Court Submissions Practice Note 2023, the Civil Electronic Document Practice Note 2020 and the Senior Courts Civil Electronic Document Protocol 2019.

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
