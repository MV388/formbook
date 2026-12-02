# District Court: statement of claim

A District Court civil claim, headed "IN THE DISTRICT COURT AT <PLACE>" and "I TE KŌTI-Ā-ROHE KI <NAME>": parties, facts, a table of invoices, the cause of action, relief as a lettered `1)` list, signature and the address-for-service memorandum.

> **Not verified.** This court's own rules have not been read; it uses the High Court's margin and page numbering as a stand-in. See [../rules.md](../rules.md) and [the New Zealand README](../../README.md).

| Path | What |
|---|---|
| `typst/main.typ` | Entry point: reads the INPUT, calls `nz-document` from [lib/typst/nz/nz-doc.typ](../../../../lib/typst/nz/nz-doc.typ) with this court's [typst/params.typ](../typst/params.typ). |
| `usage/INPUT-statement-of-claim-2.md` | Fictional sample: every party, fact, person and citation is invented. |
| `usage/OUTPUT-statement-of-claim-2.typst.pdf` | Its render (3 pages, A4). |

There is no real filed example here yet (`usage/FILED-EXAMPLE-statement-of-claim.pdf` with `usage/SOURCE.md`).

Markdown contract: [the New Zealand README](../../README.md#the-markdown-contract).

```sh
just new nzdc statement-of-claim ./my-statement-of-claim.md      # start from the sample; replace every party, fact and citation
just build nzdc statement-of-claim ./my-statement-of-claim.md    # -> ./my-statement-of-claim.pdf; then look at every page
```
