# High Court: memorandum of counsel

Counsel's memorandum to the Court, e.g. for a judicial issues conference: "May it please the Court", numbered paragraphs, a proposed timetable as a table, counsel's signature.

> **Checked against the High Court Rules 2016** (version as at 4 September 2026); the rule for each feature is cited in [../rules.md](../rules.md). The rules set no typeface, size or spacing; those are conventions. The High Court's practice notes prefer joint memoranda on the Commercial List and with a Proceeding Timeline (see ../rules.md, NZHC-CONT-011).

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-memorandum-of-counsel-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-memorandum-of-counsel-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-memorandum-of-counsel.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc memorandum-of-counsel ./my-memorandum-of-counsel.md      # start from the sample; replace every party, fact and citation
just build nzhc memorandum-of-counsel ./my-memorandum-of-counsel.md    # -> ./my-memorandum-of-counsel.pdf; then look at every page
```
