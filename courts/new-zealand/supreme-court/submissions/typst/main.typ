// Entrypoint. tools/render.sh (fb render) compiles it with the repository as --root and the INPUT as
// `--input sample=<repo-relative path>`. The layout is lib/typst/nz/nz-doc.typ; the numbers are the
// court's (../../typst/params.typ, from ../../rules.md).
#import "/lib/typst/nz/nz-doc.typ": nz-document, split-frontmatter
#import "/courts/new-zealand/supreme-court/typst/params.typ": params

// Typeface: the Supreme Court Rules 2004 name none, only 12 point or larger (../../rules.md, NZSC-FORM-003); Liberation Serif has Times New Roman's metrics.
#let font-family = "Liberation Serif"

#let src = read("/" + sys.inputs.at("sample", default: "courts/new-zealand/supreme-court/submissions/usage/INPUT-submissions-2.md"))
#let (meta, body) = split-frontmatter(src)
#nz-document(meta, body, court: "supreme-court", kind: "submissions", font: font-family, params: (..params, toc: true, require-certificate: true))  // SCR r 36(1): a table of contents; SC Submissions Practice Note 2023 para 6(2): publication certificate
