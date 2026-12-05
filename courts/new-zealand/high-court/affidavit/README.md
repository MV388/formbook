# High Court: affidavit

In the first person, with the deponent's full name, place of residence and occupation (r 9.76(1)); the jurat with the taker's statement of date, place and qualification (r 9.76(3)), the last paragraph kept on its page; initials boxes on each earlier page (r 9.76(4)); an exhibit note page per exhibit (r 9.77). `oath: affirm` gives the statutory words of an affirmation and its jurat (Oaths and Declarations Act 1957 s 4(3)).

> **Checked against the High Court Rules 2016** (version as at 4 September 2026) and the **Oaths and Declarations Act 1957** (version as at 27 November 2025); the rule for each feature is cited in [../rules.md](../rules.md).

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-affidavit-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-affidavit-2.typst.pdf` | Its render (5 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-affidavit.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzhc affidavit ./my-affidavit.md      # start from the sample; replace every party, fact and citation
just build nzhc affidavit ./my-affidavit.md    # -> ./my-affidavit.pdf; then look at every page
```
