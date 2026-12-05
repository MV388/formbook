# District Court: notice of proceeding

Filed with every statement of claim (rr 5.25, 5.26): form 1, signed by the plaintiff or its solicitor, with the form's "Information for defendant(s)". The sample carries the form's own words; choose the statements that apply, and add the form's notice for a defendant served overseas where it applies.

> **Checked against the District Court Rules 2014** (version as at 23 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). The District Court has no current practice note on the form of civil documents.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-notice-of-proceeding-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-notice-of-proceeding-2.typst.pdf` | Its render (4 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-notice-of-proceeding.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzdc notice-of-proceeding ./my-notice-of-proceeding.md      # start from the sample; replace every party, fact and citation
just build nzdc notice-of-proceeding ./my-notice-of-proceeding.md    # -> ./my-notice-of-proceeding.pdf; then look at every page
```
