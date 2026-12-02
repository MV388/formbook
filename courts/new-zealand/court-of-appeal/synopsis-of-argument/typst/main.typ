// Entrypoint. tools/render.sh (fb render) compiles it with the repository as --root and the INPUT as
// `--input sample=<repo-relative path>`. The layout is lib/typst/nz/nz-doc.typ; the numbers are the
// court's (../../typst/params.typ, from ../../rules.md).
#import "/lib/typst/nz/nz-doc.typ": nz-document, split-frontmatter
#import "/courts/new-zealand/court-of-appeal/typst/params.typ": params

// Typeface: the Court of Appeal (Civil) Rules 2005 name none, only 12 point or larger (../../rules.md, NZCA-FORM-003); Liberation Serif has Times New Roman's metrics.
#let font-family = "Liberation Serif"

#let src = read("/" + sys.inputs.at("sample", default: "courts/new-zealand/court-of-appeal/synopsis-of-argument/usage/INPUT-synopsis-of-argument-2.md"))
#let (meta, body) = split-frontmatter(src)
#nz-document(meta, body, court: "court-of-appeal", kind: "submissions", font: font-family, params: (..params, single-pitch: 20.7pt, footnote-pitch: 20.7pt, foot-pitch: 20.7pt))  // CAR r 40E(3)(b): 1.5 line spacing
