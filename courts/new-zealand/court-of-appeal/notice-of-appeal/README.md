# Court of Appeal: notice of appeal

In form 2 of Schedule 1 (r 30): the decision appealed against, the specific grounds, the judgment sought, the legal aid statement, date and signature of the appellant or its lawyer, and the address for service. The heading is the one r 9(1) prescribes.

> **Checked against the Court of Appeal (Civil) Rules 2005** (version as at 1 September 2024); the rule for each feature is cited in [../rules.md](../rules.md). And against its practice notes: the Civil Appeals Practice Note 2022, the Electronic Document Practice Note 2019 and the Senior Courts Civil Electronic Document Protocol 2019.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-notice-of-appeal-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-notice-of-appeal-2.typst.pdf` | Its render (2 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-notice-of-appeal.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzca notice-of-appeal ./my-notice-of-appeal.md      # start from the sample; replace every party, fact and citation
just build nzca notice-of-appeal ./my-notice-of-appeal.md    # -> ./my-notice-of-appeal.pdf; then look at every page
```
