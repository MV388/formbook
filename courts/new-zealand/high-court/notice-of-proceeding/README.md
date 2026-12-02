# High Court: notice of proceeding

Filed with every statement of claim (rr 5.22, 5.23): form G 2, signed by the plaintiff or its solicitor, with the form G 3 memorandum attached for the Registrar. The sample carries the forms' own words; choose the statements that apply.

> **Checked against the High Court Rules 2016** (version as at 4 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). The rules set no typeface, size or spacing; those are conventions.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-notice-of-proceeding-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-notice-of-proceeding-2.typst.pdf` | Its render (4 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-notice-of-proceeding.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc notice-of-proceeding ./my-notice-of-proceeding.md      # start from the sample; replace every party, fact and citation
just build nzhc notice-of-proceeding ./my-notice-of-proceeding.md    # -> ./my-notice-of-proceeding.pdf; then look at every page
```
