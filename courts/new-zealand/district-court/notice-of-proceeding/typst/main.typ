// Entrypoint. tools/render.sh (fb render) compiles it with the repository as --root and the INPUT as
// `--input sample=<repo-relative path>`. The layout is lib/typst/nz/nz-doc.typ; the numbers are the
// court's (../../typst/params.typ, from ../../rules.md).
#import "/lib/typst/nz/nz-doc.typ": nz-document, split-frontmatter
#import "/courts/new-zealand/district-court/typst/params.typ": params

// Typeface: the District Court Rules 2014 name none (../../rules.md, NZDC-FORM-003); Liberation Serif has Times New Roman's metrics.
#let font-family = "Liberation Serif"

#let src = read("/" + sys.inputs.at("sample", default: "courts/new-zealand/district-court/notice-of-proceeding/usage/INPUT-notice-of-proceeding-2.md"))
#let (meta, body) = split-frontmatter(src)
#nz-document(meta, body, court: "district-court", kind: "application", font: font-family, params: (..params, cover-only: true))  // DCR r 5.13(1)
