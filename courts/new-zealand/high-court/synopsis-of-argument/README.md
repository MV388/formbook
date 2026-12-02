# High Court: synopsis of argument

On a defended interlocutory application (r 7.39): the general nature of the case, a chronology of the material facts and the principal submissions, together not more than 10 pages (`eval.yaml`: `page_limit: 11`, the cover sheet plus 10), with a paginated set of documents and a list of authorities.

> **Checked against the High Court Rules 2016** (version as at 4 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). The rules set no typeface, size or spacing; those are conventions.

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-synopsis-of-argument-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-synopsis-of-argument-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-synopsis-of-argument.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc synopsis-of-argument ./my-synopsis-of-argument.md      # start from the sample; replace every party, fact and citation
just build nzhc synopsis-of-argument ./my-synopsis-of-argument.md    # -> ./my-synopsis-of-argument.pdf; then look at every page
```
