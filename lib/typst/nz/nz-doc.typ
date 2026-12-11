// New Zealand court documents: the shared layout behind every template under courts/new-zealand/.
//
// One function, `nz-document(meta, body, ..)`, sets a filing as New Zealand senior and District Court
// documents are set: A4, a first page (front sheet) carrying the court's heading in English and te reo
// Māori, the file number, the title of the proceeding (UNDER / BETWEEN / AND), the description of the
// document and its date, and the solicitor's and counsel's details at the foot; then the body with every
// numbered paragraph numbered consecutively through the document, and the closing blocks the document
// type needs (signature, address for service, jurat, exhibit notes).
//
// Content-agnostic: every word a filer would change comes from the INPUT (YAML frontmatter + markdown).
// The only fixed words are court names and the standing phrases of the closing blocks; each is cited in
// courts/new-zealand/*/rules.md. Numbers that a court's rules fix are passed in `params` by the doc folder
// (the template's main.typ), never hard-coded here.

#import "@preview/cmarker:0.1.10"

// ---------------------------------------------------------------------------------------------------------
// Court names
// ---------------------------------------------------------------------------------------------------------

// High Court registries: English name -> te reo Māori name, as High Court Rules 2016, Schedule 1, form G 1
// sets them out (r 5.11(1)(b)), version as at 4 September 2026. A filer can override any entry with
// `registry_mi:` in the frontmatter.
#let place-names-mi = (
  "Auckland": "Tāmaki Makaurau",
  "Wellington": "Te Whanganui-a-Tara",
  "Christchurch": "Ōtautahi",
  "Hamilton": "Kirikiriroa",
  "Tauranga": "Tauranga Moana",
  "Rotorua": "Te Rotorua-nui-a-Kahumatamomoe",
  "Napier": "Ahuriri",
  "Palmerston North": "Te Papaioea",
  "Whanganui": "Whanganui",
  "New Plymouth": "Ngāmotu",
  "Nelson": "Whakatū",
  "Blenheim": "Te Waiharakeke",
  "Dunedin": "Ōtepoti",
  "Invercargill": "Waihōpai",
  "Whangārei": "Whangārei-terenga-parāoa",
  "Gisborne": "Tūranganui-a-Kiwa",
  "Masterton": "Whakaoriori",
  "Timaru": "Te Tihi-o-Maru",
  "Greymouth": "Māwhera",
)

// District Court registries: English name -> te reo Māori name, as District Court Rules 2014, Schedule 2,
// forms 1 and 2 set them out (r 5.14(1)(b)), version as at 23 September 2026: all 58. `place_mi:` overrides one.
#let dc-place-names-mi = (
  "Alexandra": "Manuherekia",
  "Ashburton": "Hakatere",
  "Auckland": "Tāmaki Makaurau",
  "Blenheim": "Te Waiharakeke",
  "Chatham Islands": "Wharekauri",
  "Christchurch": "Ōtautahi",
  "Dannevirke": "Tāmaki-nui-a-Rua",
  "Dargaville": "Tākiwira",
  "Dunedin": "Ōtepoti",
  "Gisborne": "Tūranganui-a-Kiwa",
  "Gore": "Maruawai",
  "Greymouth": "Māwhera",
  "Hamilton": "Kirikiriroa",
  "Hastings": "Heretaunga",
  "Huntly": "Rāhui Pōkeka",
  "Hutt Valley": "Te Awakairangi",
  "Hāwera": "Hāwera",
  "Invercargill": "Waihōpai",
  "Kaikohe": "Kaikohe",
  "Kaikōura": "Kaikōura",
  "Kaitaia": "Kaitaia",
  "Levin": "Taitoko",
  "Manukau": "Manukau",
  "Marton": "Tūtaenui",
  "Masterton": "Whakaoriori",
  "Morrinsville": "Morenawhira",
  "Napier": "Ahuriri",
  "Nelson": "Whakatū",
  "New Plymouth": "Ngāmotu",
  "North Shore": "Ōkahukura",
  "Oamaru": "Te Oha-a-Maru",
  "Ohakune": "Ōhakune",
  "Palmerston North": "Te Papaioea",
  "Papakura": "Papakura",
  "Porirua": "Porirua",
  "Pukekohe": "Pukekohe",
  "Queenstown": "Tāhuna",
  "Rotorua": "Te Rotorua-nui-a-Kahumatamomoe",
  "Ruatoria": "Ruatōrea",
  "Taihape": "Taihape",
  "Taumarunui": "Taumarunui",
  "Taupō": "Taupō-nui-a-Tia",
  "Tauranga": "Tauranga Moana",
  "Te Awamutu": "Te Awamutu",
  "Te Kuiti": "Te Kūiti",
  "Thames": "Pārāwai",
  "Timaru": "Te Tihi-o-Maru",
  "Tokoroa": "Tokoroa",
  "Waihi": "Waihī",
  "Waipukurau": "Waipukurau",
  "Wairoa": "Te Wairoa",
  "Waitākere": "Waitākere",
  "Wellington": "Te Whanganui-a-Tara",
  "Westport": "Kawatiri",
  "Whakatāne": "Whakatāne",
  "Whanganui": "Whanganui",
  "Whangārei": "Whangārei-terenga-parāoa",
  "Ōpōtiki": "Ōpōtiki",
)

#let need(meta, key, who: "nz-document") = {
  if key not in meta { panic(who + ": missing required frontmatter field `" + key + "`") }
  meta.at(key)
}

#let mi-name(meta, key, place, table: place-names-mi) = {
  if key in meta { return meta.at(key) }
  if place in table { return table.at(place) }
  panic("nz-document: no te reo Māori name known for `" + place + "`; give it as `" + key + ":` in the frontmatter")
}

/// The heading lines of the court, as (english: (..), maori: (..)).
#let court-heading(court, meta) = {
  if court == "supreme-court" {
    (english: ("IN THE SUPREME COURT OF NEW ZEALAND",), maori: ("I TE KŌTI MANA NUI O AOTEAROA",))
  } else if court == "court-of-appeal" {
    (english: ("IN THE COURT OF APPEAL OF NEW ZEALAND",), maori: ("I TE KŌTI PĪRA O AOTEAROA",))
  } else if court == "high-court" {
    let reg = need(meta, "registry")
    (
      english: ("IN THE HIGH COURT OF NEW ZEALAND", upper(reg) + " REGISTRY"),
      maori: ("I TE KŌTI MATUA O AOTEAROA", upper(mi-name(meta, "registry_mi", reg)) + " ROHE"),
    )
  } else if court == "district-court" {
    let place = need(meta, "place")
    (
      english: ("IN THE DISTRICT COURT AT " + upper(place),),
      maori: ("I TE KŌTI-Ā-ROHE KI " + upper(mi-name(meta, "place_mi", place, table: dc-place-names-mi)),),
    )
  } else {
    panic("nz-document: unknown court `" + court + "`")
  }
}

// ---------------------------------------------------------------------------------------------------------
// Parameters
// ---------------------------------------------------------------------------------------------------------

// Defaults for every NZ doc folder. A doc folder's main.typ passes the numbers its court's rules.md
// states (`params:`), which are merged over these. Rule citations are to the High Court Rules 2016 (HCR),
// version as at 4 September 2026; values with no rule are conventions (courts/new-zealand/README.md).
#let default-params = (
  paper: "a4",                // HCR r 5.3(2)
  margin-left: 210mm / 4,     // HCR r 5.5(1): at least one-quarter of the width of the paper
  cover-only: false,          // HCR r 5.10(1): true for an originating document or notice of interlocutory application
  first-page-number: 1,       // HCR r 5.7(2)-(3): the cover sheet is not numbered; the next page is 1
  initials: false,            // HCR r 9.76(4): affidavits, a space for the deponent's and taker's initials
  margin-right: 25mm,
  margin-top: 25mm,
  margin-bottom: 25mm,
  size: 12pt,                 // body type size
  pitch: 20.7pt,              // body baseline-to-baseline: Word's "1.5 lines" for a 12 pt Times-metric face
  single-pitch: 13.8pt,       // quotations, headings, front sheet, closing blocks: Word's "single"
  para-gap: 10pt,             // extra space between paragraphs
  footnote-size: 10pt,
  footnote-pitch: 11.5pt,
  foot-size: 10pt,            // solicitor/counsel details at the foot of the first page
  foot-pitch: 12.5pt,         // their baseline-to-baseline distance
  toc: false,                 // a table of contents after the cover sheet (Supreme Court Rules 2004 r 36(1))
  require-certificate: false, // a publication certificate on the cover (Supreme Court Submissions Practice Note 2023 para 6(2))
  title-size: 14pt,
  label-width: 38mm,          // UNDER / BETWEEN / AND column of the title of proceeding
  num-width: 12.5mm,          // hanging number column of a numbered paragraph
  sub-num-width: 10mm,        // (a) and (i) columns
  quote-indent: 12.5mm,
  justify: true,
)

// ---------------------------------------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------------------------------------

/// Inline markdown (italics, macrons, links) from a frontmatter string.
#let inl(s) = {
  if type(s) == content { return s }
  cmarker.render(str(s), raw-typst: false, smart-punctuation: true, set-document-title: false)
}

/// Split "---\nyaml\n---\nbody" into (meta, body).
#let split-frontmatter(src) = {
  let m = src.match(regex("^---\r?\n([\\s\\S]*?)\r?\n---[ \t]*\r?\n"))
  if m == none { panic("nz-document: the INPUT must start with a YAML frontmatter block") }
  (yaml(bytes(m.captures.at(0))), src.slice(m.end))
}

/// Number every top-level ordered-list item of the markdown consecutively through the document, so a
/// paragraph keeps its number across headings (a CommonMark list starts at the number its first item
/// carries; each list after a heading would otherwise start again at 1).
///
/// A marker that gets wider ("1." becoming "10.") moves the item's content column right, so the
/// item's indented lines (sub-paragraphs, quotations) are shifted by the same number of spaces and stay
/// nested. Fenced code and `<lettered>` blocks (relief, lettered lists outside the paragraph count)
/// are left alone.
///
/// Two markers, both plain markdown (the content gate reads the INPUT as written):
///   - a top-level list numbered `1)` rather than `1.` is lettered (a), (b), (c) and its items are not
///     numbered paragraphs (the relief claimed, the orders sought, a schedule): it is wrapped here in an
///     internal `<lettered>` block;
///   - a line `[signature]` places the signature block there (the repo's signature marker).
#let renumber(src) = {
  let n = 0
  let fence = false
  let lettered = false
  let shift = 0
  let prev-blank = true
  let out = ()
  for line in src.split("\n") {
    let t = line.trim(at: start)
    let blank = t == ""
    let col0 = not blank and not (line.starts-with(" ") or line.starts-with("\t"))
    if t.starts-with("```") or t.starts-with("~~~") { fence = not fence }
    if not fence {
      let paren = line.match(regex("^\d{1,9}\)[ \t]+"))
      let dot = line.match(regex("^(\d{1,9})\.([ \t]+)"))
      if lettered and col0 and prev-blank and paren == none {
        out.push("</lettered>")
        out.push("")
        lettered = false
      }
      if paren != none and not lettered {
        out.push("")
        out.push("<lettered>")
        out.push("")
        lettered = true
        shift = 0
      }
      if t.trim() == "[signature]" {
        line = "<signature>"
      } else if dot != none and not lettered {
        n += 1
        shift = calc.max(0, str(n).len() - dot.captures.at(0).len())
        line = str(n) + "." + dot.captures.at(1) + line.slice(dot.end)
      } else if not blank and not col0 {
        line = " " * shift + line
      } else if col0 and prev-blank {
        // text at column 0 after a blank line ends the list item; without one it is a lazy continuation
        shift = 0
      }
    }
    prev-blank = blank
    out.push(line)
  }
  if lettered { out.push(""); out.push("</lettered>") }
  out.join("\n")
}


/// (body, definitions): the markdown without its footnote definitions (a line `[^x]: ...` and the lines that
/// continue it), and those definitions.
#let split-footnote-defs(src) = {
  let defs = ()
  let rest = ()
  let in-def = false
  for line in src.split("\n") {
    if line.match(regex("^\[\^[^\]]+\]:")) != none {
      in-def = true
      defs.push(line)
    } else if in-def and (line.trim() == "" or line.starts-with("    ") or line.starts-with("\t")) {
      defs.push(line)
    } else {
      in-def = false
      rest.push(line)
    }
  }
  (rest.join("\n"), defs.join("\n"))
}

/// (head, tail): the markdown before and from the last top-level numbered paragraph (an affidavit's last
/// paragraph is kept on the page of its jurat). tail is none when there is no numbered paragraph.
#let split-last-item(src) = {
  let lines = src.split("\n")
  let at = none
  let fence = false
  let lettered = false
  for (i, line) in lines.enumerate() {
    let t = line.trim(at: start)
    if t.starts-with("<lettered") { lettered = true }
    if t.starts-with("</lettered") { lettered = false }
    if t.starts-with("```") or t.starts-with("~~~") { fence = not fence }
    if not fence and not lettered and line.match(regex("^\d{1,9}[.)][ \t]+")) != none { at = i }
  }
  if at == none { (src, none) } else { (lines.slice(0, at).join("\n"), lines.slice(at).join("\n")) }
}

/// `<lettered>` ... `</lettered>` in the markdown: a list lettered (a), (b) whose items are not
/// numbered paragraphs (the relief claimed, the orders sought).
#let lettered-block(p) = (attrs, body) => {
  set enum(full: true, numbering: (..ns) => {
    let n = ns.pos()
    let lab = if n.len() == 1 { "(" + numbering("a", n.last()) + ")" } else { "(" + numbering("i", n.last()) + ")" }
    box(width: p.sub-num-width, lab)
  })
  pad(left: p.num-width, body)
}

/// A single-spaced block (front sheet, closing blocks, quotations).
#let single(p, body) = {
  set par(leading: p.single-pitch - p.size, spacing: p.single-pitch - p.size + 4pt, justify: false, first-line-indent: 0pt)
  body
}

// ---------------------------------------------------------------------------------------------------------
// Front sheet (first page)
// ---------------------------------------------------------------------------------------------------------

#let heading-block(court, meta) = {
  let h = court-heading(court, meta)
  let lines = h.english
  if meta.at("te_reo", default: true) { lines += h.maori }
  text(weight: "bold", lines.map(l => [#l]).join(linebreak()))
}

/// UNDER / IN THE MATTER OF / BETWEEN / AND, label column and name column; each party's description
/// (Plaintiff, First Defendant, Appellant) on the line under its name.
#let title-of-proceeding(meta, p) = {
  let rows = ()
  for m in meta.at("matters", default: ()) {
    rows.push((text(weight: "bold", upper(need(m, "label"))), inl(need(m, "text"))))
    rows.push(([], v(2pt)))
  }
  let parties = need(meta, "parties")
  if type(parties) != array or parties.len() < 1 { panic("nz-document: `parties` must be a non-empty list") }
  for (i, party) in parties.enumerate() {
    let label = party.at("label", default: if i == 0 { "BETWEEN" } else { "AND" })
    let names = need(party, "names")
    if type(names) == str { names = (names,) }
    let cell = {
      text(weight: "bold", names.map(n => upper(n)).join(linebreak()))
      // HCR r 5.11(1)(g), form G 1: a statement of claim gives each party's place of residence and occupation
      if "description" in party { linebreak(); inl(party.description) }
      if "role" in party { linebreak(); inl(party.role) }
    }
    rows.push((text(weight: "bold", upper(label)), cell))
    if i < parties.len() - 1 { rows.push(([], v(4pt))) }
  }
  grid(columns: (p.label-width, 1fr), row-gutter: p.single-pitch - p.size, ..rows.flatten())
}

#let title-block(meta, p) = {
  let date-label = meta.at("date_label", default: "Dated")
  line(length: 100%, stroke: 0.6pt)
  v(6pt)
  align(center, {
    text(size: p.title-size, weight: "bold", upper(inl(need(meta, "title"))))
    if "subtitle" in meta {
      linebreak()
      text(weight: "bold", inl(meta.subtitle))
    }
    v(8pt)
    // HCR r 5.10(1)(a): the cover sheet of an originating document or notice of interlocutory application
    // includes only the heading, the description, the next event date, the assigned Judge and the r 5.16
    // details, so it carries no date line and no other lines.
    let lines = ()
    if not p.cover-only {
      lines.push(if "date" in meta [#date-label #meta.date] else [#date-label #box(width: 40mm, repeat[\_])])
    }
    if "next_event" in meta { lines.push([Next event date: #inl(meta.next_event)]) }
    if "judge" in meta { lines.push([Judicial officer: #inl(meta.judge)]) }
    if not p.cover-only { lines += meta.at("cover_lines", default: ()).map(inl) }
    lines.join(linebreak())
  })
  v(6pt)
  line(length: 100%, stroke: 0.6pt)
}

/// Solicitor's and counsel's details at the foot of the first page: one column per entry of `foot:`.
#let foot-block(meta, p) = {
  let foot = meta.at("foot", default: ())
  if foot.len() == 0 { return }
  set text(size: p.foot-size)
  set par(leading: p.foot-pitch - p.foot-size, spacing: p.foot-pitch - p.foot-size, justify: false, first-line-indent: 0pt)
  line(length: 100%, stroke: 0.6pt)
  v(4pt)
  grid(
    columns: foot.map(_ => 1fr),
    column-gutter: 8mm,
    ..foot.map(f => {
      if "label" in f { text(weight: "bold", inl(f.label)); linebreak() }
      need(f, "lines").map(inl).join(linebreak())
    }),
  )
}

#let front-sheet(court, meta, p) = {
  if p.cover-only {
    for k in ("cover_lines", "certificate") {
      if k in meta { panic("nz-document: `" + k + "` is not allowed on this cover sheet (High Court Rules r 5.10(1)(a), District Court Rules r 5.13(1)(a): heading, description, next event date, Judge and foot details only); use `next_event:` and `judge:`") }
    }
  }
  single(p, {
    grid(
      columns: (1fr, auto),
      column-gutter: 8mm,
      heading-block(court, meta),
      align(right, text(weight: "bold", need(meta, "file_number"))),
    )
    v(16pt)
    title-of-proceeding(meta, p)
    v(16pt)
    title-block(meta, p)
    // `certificate: false` records that the Court has directed that no certificate is needed (SC Submissions
    // Practice Note 2023 para 9); a doc folder with `require-certificate` refuses to render without one.
    let cert = meta.at("certificate", default: none)
    if cert == none and p.require-certificate {
      panic("nz-document: this document needs a `certificate:` that it is suitable for publication (Supreme Court Submissions Practice Note 2023 para 6(2)); write `certificate: false` only if the Court has directed otherwise (para 9)")
    }
    if cert != none and cert != false {
      v(12pt)
      block(width: 100%, stroke: 0.6pt, inset: 6pt, inl(cert))
    }
    v(1fr)
    foot-block(meta, p)
  })
}

// ---------------------------------------------------------------------------------------------------------
// Closing blocks
// ---------------------------------------------------------------------------------------------------------

/// `signature:` a map (or a list of maps, side by side): name, role, optional date and lines.
#let signature-block(meta, p) = {
  if "signature" not in meta { return }
  let sigs = meta.signature
  if type(sigs) == dictionary { sigs = (sigs,) }
  let date = meta.at("signature_date", default: meta.at("date", default: none))
  block(breakable: false, width: 100%, above: p.pitch + p.para-gap, single(p, {
    if date != none and meta.at("signature_dated", default: true) [#meta.at("signature_date_label", default: "Dated") #date]
    v(2.2 * p.single-pitch)
    grid(
      columns: if sigs.len() == 1 { (1fr, 75mm) } else { sigs.map(_ => 1fr) },
      column-gutter: 10mm,
      ..(if sigs.len() == 1 { ([],) } else { () }),
      ..sigs.map(s => {
        line(length: 100%, stroke: 0.6pt)
        v(2pt)
        inl(need(s, "name"))
        if "role" in s { linebreak(); inl(s.role) }
        for l in s.at("lines", default: ()) { linebreak(); inl(l) }
      }),
    )
  }))
}

/// The memorandum at the end of the first document a party files: HCR r 5.44, in the words of
/// Schedule 1 form G 10. `address_for_service:` party ("the plaintiff"), address, and
///   - Statement A (party in person): no `solicitor`;
///   - Statement B: `solicitor`, `firm`;
///   - Statement C: also `postal_address` and `agent` (a solicitor's agent in the proceeding);
/// and any of `po_box`, `dx`, `fax`, `email` by which service will be accepted (r 5.44(1)(e)).
#let service-block(meta, p) = {
  if "address_for_service" not in meta { return }
  let a = meta.address_for_service
  let party = need(a, "party")
  let solicitor = a.at("solicitor", default: none)
  let statement-c = "agent" in a
  let who = if solicitor == none { "the party" } else { "the solicitor" }
  block(breakable: false, width: 100%, above: 2 * p.pitch, single(p, {
    line(length: 100%, stroke: 0.6pt)
    v(4pt)
    if solicitor == none {
      [This document is filed by #party in person. ]
    } else if statement-c {
      [This document is filed by #inl(solicitor), solicitor for #party, of the firm #inl(need(a, "firm")), whose postal address is #inl(need(a, "postal_address")). ]
    } else {
      [This document is filed by #inl(solicitor), solicitor for #party, of the firm #inl(need(a, "firm")). ]
    }
    [The address for service of #party is #inl(need(a, "address")).]
    if statement-c { parbreak(); [The solicitor's agent in the proceeding is #inl(a.agent).] }
    let alts = ()
    if "po_box" in a { alts.push([posted to #who at #inl(a.po_box)]) }
    if "dx" in a { alts.push([left for #who at a document exchange for direction to #inl(a.dx)]) }
    if "fax" in a { alts.push([transmitted to #who by fax to #inl(a.fax)]) }
    if "email" in a { alts.push([emailed to #who at #inl(a.email)]) }
    if alts.len() > 0 {
      parbreak()
      let on = if statement-c { "the party" } else { "the filing party" }
      [Documents for service on #on may be left at that address for service or may be—]
      let items = alts.enumerate().map(((i, x)) => [#x#if i < alts.len() - 1 [; or] else [.]])
      enum(numbering: "(a)", indent: 6mm, body-indent: 4mm, spacing: 4pt, ..items)
    }
  }))
}

/// `oath:` swear (the default) or affirm. An affirmation in writing begins "I, AB, of [specify], solemnly and
/// sincerely affirm" (Oaths and Declarations Act 1957 s 4(3)); "affirm" gives those words. Any other text is
/// printed as given.
#let oath-words(meta) = {
  let o = meta.at("oath", default: "swear")
  if o == "affirm" { "solemnly and sincerely affirm" } else { o }
}

#let affirmed(meta) = not oath-words(meta).starts-with("swear")

/// Affidavit opening: "I, <name>, of <place>, <occupation>, swear:" (HCR r 9.76(1)(a)-(b); ODA s 4(3)).
#let deponent-line(meta, p) = {
  let d = need(meta, "deponent", who: "nz affidavit")
  par(first-line-indent: 0pt, [I, #text(weight: "bold", inl(need(d, "name"))), of #inl(need(d, "of")), #inl(need(d, "occupation")), #oath-words(meta):])
}

#let jurat-word(meta) = {
  let j = meta.at("jurat", default: (:))
  if "word" in j { return j.word }
  if affirmed(meta) { "AFFIRMED" } else { "SWORN" }
}

/// Jurat: where and when sworn or affirmed, before whom; the deponent signs on the right.
#let jurat-block(meta, p) = {
  let j = need(meta, "jurat", who: "nz affidavit")
  let d = need(meta, "deponent", who: "nz affidavit")
  block(breakable: false, width: 100%, above: p.pitch, single(p, grid(
    columns: (1fr, 1fr),
    column-gutter: 12mm,
    {
      [#metadata("jurat") <nz-jurat>]
      // ODA s 4(3): the form instead of jurat for an affirmation is "Affirmed at [place, date] before me."
      [#text(weight: "bold", jurat-word(meta)) at #inl(need(j, "place")) #inl(need(j, "when")) before me#if affirmed(meta) [.] else [:]]
      v(2.5 * p.single-pitch)
      line(length: 90%, stroke: 0.6pt)
      v(2pt)
      inl(j.at("before", default: "A Solicitor of the High Court of New Zealand"))
    },
    {
      v(2 * p.single-pitch)
      line(length: 100%, stroke: 0.6pt)
      v(2pt)
      inl(need(d, "name"))
    },
  )))
}

/// One page per exhibit: the note the person before whom the affidavit is sworn signs.
#let exhibit-sheets(meta, p) = {
  let exhibits = meta.at("exhibits", default: ())
  if exhibits.len() == 0 { return }
  let j = need(meta, "jurat", who: "nz affidavit")
  let d = need(meta, "deponent", who: "nz affidavit")
  for x in exhibits {
    pagebreak()
    v(1fr)
    single(p, align(center, block(width: 80%, {
      set align(left)
      [This is the exhibit marked "#need(x, "mark")" referred to in the affidavit of #inl(need(d, "name")) #lower(jurat-word(meta)) at #inl(need(j, "place")) #inl(need(j, "when")) before me:]
      v(3 * p.single-pitch)
      line(length: 70%, stroke: 0.6pt)
      v(2pt)
      inl(j.at("before", default: "A Solicitor of the High Court of New Zealand"))
      if "description" in x {
        v(2 * p.single-pitch)
        align(center, text(weight: "bold", inl(x.description)))
      }
    })))
    v(1fr)
  }
}

/// The addressees of an interlocutory application, as forms G 31 and G 32 set them out (HCR r 7.19(4)):
/// "To the Registrar of the High Court at <place>", then "and" / "To <party>" for each other addressee.
#let addressees-block(meta, p) = {
  let to = meta.at("to", default: ())
  if to.len() == 0 { return }
  single(p, to.enumerate().map(((i, t)) => if i == 0 [To #inl(t)] else [and \ To #inl(t)]).join(linebreak()))
  v(p.pitch)
}

// ---------------------------------------------------------------------------------------------------------
// The document
// ---------------------------------------------------------------------------------------------------------

/// `court`: supreme-court | court-of-appeal | high-court | district-court.
/// `kind`: affidavit | application | pleading | memorandum | submissions (selects the closing blocks).
/// `font`: the family the doc folder declares (`#let font-family` in its main.typ, checked by Gate 1).
#let nz-document(meta, body, court: none, kind: none, font: none, params: (:)) = {
  if court == none or kind == none or font == none { panic("nz-document: court, kind and font are required") }
  let p = default-params
  for (k, v) in params { p.insert(k, v) }
  let gap = p.pitch - p.size

  set document(title: str(need(meta, "title")), author: ())
  set page(
    paper: p.paper,
    margin: (left: p.margin-left, right: p.margin-right, top: p.margin-top, bottom: p.margin-bottom),
    // HCR r 5.7(2)-(3): the cover sheet is not numbered; the pages after it are numbered from 1.
    // HCR r 9.76(4): an affidavit's pages between the cover sheet and the taker's statement are initialled
    // by the deponent and the taker: two empty boxes at the right of the footer (graphics, no text).
    footer: context if here().page() > 1 {
      align(center, text(size: p.size, counter(page).display()))
      let j = query(<nz-jurat>)
      if p.initials and j.len() > 0 and here().page() < j.first().location().page() {
        place(right + horizon, stack(dir: ltr, spacing: 3mm, ..range(2).map(_ => rect(width: 14mm, height: 9mm, stroke: 0.5pt))))
      }
    },
    footer-descent: 40%,
  )
  // A fixed 1 em line box (0.8 above the baseline, 0.2 below), so `pitch - size` is exactly the leading.
  set text(font: font, size: p.size, lang: "en", region: "NZ", hyphenate: false, top-edge: 0.8em, bottom-edge: -0.2em)
  set par(justify: p.justify, leading: gap, spacing: gap + p.para-gap, first-line-indent: 0pt)

  // Numbered paragraphs 1., sub-paragraphs (a), (i), (A): hanging, each number in a fixed column.
  set enum(full: true, indent: 0pt, body-indent: 0pt, number-align: start + top, spacing: gap + p.para-gap, numbering: (..ns) => {
    let n = ns.pos()
    let k = n.last()
    let (lab, w) = if n.len() == 1 { (str(k) + ".", p.num-width) }
      else if n.len() == 2 { ("(" + numbering("a", k) + ")", p.sub-num-width) }
      else if n.len() == 3 { ("(" + numbering("i", k) + ")", p.sub-num-width) }
      else { ("(" + numbering("A", k) + ")", p.sub-num-width) }
    box(width: w, lab)
  })
  set list(indent: 0pt, body-indent: 5mm, spacing: gap + p.para-gap)

  show heading: it => block(width: 100%, above: p.pitch + p.para-gap, below: gap + p.para-gap, sticky: true, {
    set par(leading: p.single-pitch - p.size, justify: false)
    set text(size: p.size)
    if it.level == 1 { text(weight: "bold", it.body) }
    else if it.level == 2 { text(weight: "bold", style: "italic", it.body) }
    else { text(style: "italic", it.body) }
  })

  // A quotation inside a numbered paragraph is indented from the paragraph's text; one at the margin
  // is indented from where a numbered paragraph's text starts.
  show quote.where(block: true): it => context {
    let at-margin = here().position().x < p.margin-left + 1mm
    block(above: gap + p.para-gap, below: gap + p.para-gap, pad(
      left: p.quote-indent + if at-margin { p.num-width } else { 0pt }, right: p.quote-indent,
      single(p, { set par(justify: p.justify); it.body }),
    ))
  }

  // gap between notes: at least the line spacing of a note (Supreme Court Rules r 8(2), 1.5 lines, where set)
  set footnote.entry(separator: line(length: 30%, stroke: 0.5pt), gap: calc.max(4pt, p.footnote-pitch - p.footnote-size), clearance: 10pt, indent: 0pt)
  show footnote.entry: it => {
    // the number in a hanging column, the note's lines aligned after it
    let num = numbering(it.note.numbering, ..counter(footnote).at(it.note.location()))
    set text(size: p.footnote-size)
    set par(leading: p.footnote-pitch - p.footnote-size, spacing: p.footnote-pitch - p.footnote-size, justify: false, first-line-indent: 0pt)
    grid(columns: (6mm, 1fr), super(num), it.note.body)
  }

  set table(stroke: 0.5pt, inset: 5pt)
  show table: set par(justify: false, leading: p.single-pitch - p.size)

  // ---- page 1
  front-sheet(court, meta, p)
  pagebreak()
  counter(page).update(p.first-page-number)

  // ---- table of contents: the document's headings (levels 1 and 2), dot leaders, page numbers
  if p.toc or meta.at("toc", default: false) {
    single(p, {
      align(center, text(weight: "bold", [TABLE OF CONTENTS]))
      v(p.pitch)
      show outline.entry: it => link(it.element.location(), it.indented(none, {
        it.body()
        box(width: 1fr, inset: (x: 3pt), repeat(gap: 2pt)[.])
        it.page()
      }))
      set outline(indent: p.num-width)
      outline(title: none, depth: 2)
    })
    pagebreak()
  }

  // ---- body
  if kind == "affidavit" { deponent-line(meta, p) }
  if kind == "application" { addressees-block(meta, p) }
  // `<signature>` on a line of its own places the signature block there (before a schedule, say);
  // without it the signature closes the document.
  let sig-placed = body.match(regex("(?m)^[ \t]*\\[signature\\][ \t]*$")) != none
  let md(s) = cmarker.render(
    s,
    smart-punctuation: true, raw-typst: false, set-document-title: false, h1-level: 1,
    html: (
      lettered: ("normal", lettered-block(p)),
      signature: ("void", attrs => signature-block(meta, p)),
    ),
  )
  // The last numbered paragraph (and what follows it) is kept on one page with the closing block, so a jurat or a
  // signature never stands on a page alone. Footnote definitions, written at the end of the markdown, go to both
  // parts, so each part's references resolve.
  let keep = kind == "affidavit" or (not sig-placed and "signature" in meta)
  let (main, defs) = split-footnote-defs(renumber(body))
  let (head, tail) = if keep { split-last-item(main) } else { (main, none) }
  md(head + "\n\n" + defs)
  if tail != none { block(sticky: true, above: gap + p.para-gap, below: 0pt, md(tail + "\n\n" + defs)) }

  // ---- closing
  if kind == "affidavit" {
    jurat-block(meta, p)
    exhibit-sheets(meta, p)
  } else {
    if not sig-placed { signature-block(meta, p) }
    service-block(meta, p)
  }
}
