// pressmark — template "document"
// Reports, proposals, guides, SOPs, policies, minutes and contracts.
// Source: Markdown with YAML front matter. See templates/document/README.md.

#import "../_shared/core.typ": *
#import "../_shared/money.typ": *
#import "../_shared/components.typ": *

#let _fields = (
  "template", "brand", "output", "lang",
  "title", "subtitle", "author", "date", "version", "status", "number",
  "summary", "cover", "toc", "toc-depth", "numbered", "header", "footer",
  "confidential", "watermark", "revisions", "signatures", "signatures-heading",
  "paper", "font", "font-size", "justify", "accent",
)

#let _header-line(left-part, right-part) = {
  set text(size: 8pt, fill: colors.muted)
  grid(columns: (1fr, auto), column-gutter: 1em, left-part, right-part)
  v(-0.4em)
  line(length: 100%, stroke: 0.4pt + colors.rule)
}

#let _meta-line(d, lang) = {
  let parts = ()
  if filled(get(d, "author")) { parts.push(md(get(d, "author"))) }
  if filled(get(d, "date")) { parts.push(fmt-date(get(d, "date"), lang)) }
  if filled(get(d, "version")) { parts.push(t(lang, "version") + " " + str(get(d, "version"))) }
  if filled(get(d, "number")) { parts.push(md(get(d, "number"))) }
  parts
}

#let _title-block(d, b, lang, accent) = {
  let mark = brand-mark(b, height: 9mm, name-size: 11pt)
  if mark != none {
    grid(
      columns: (auto, 1fr), align: (left + horizon, right + horizon),
      mark,
      if filled(get(d, "confidential")) or get(d, "confidential") == true {
        text(size: 8pt, weight: "semibold", fill: colors.bad, tracking: 0.08em, upper(t(lang, "confidential")))
      },
    )
    v(8mm)
  }
  set par(justify: false)
  block(below: 0.5em, text(size: 22pt, weight: "semibold", fill: colors.ink, md(get(d, "title"))))
  if filled(get(d, "subtitle")) {
    block(below: 0.6em, text(size: 13pt, fill: colors.muted, md(get(d, "subtitle"))))
  }
  let meta = _meta-line(d, lang)
  if meta.len() > 0 {
    block(above: 0.8em, text(size: 9pt, fill: colors.muted, meta.join(h(0.5em) + sym.dot.c + h(0.5em))))
  }
  v(2mm)
  line(length: 100%, stroke: 1.2pt + accent)
  if filled(get(d, "summary")) {
    v(2mm)
    block(fill: colors.fill, inset: (x: 10pt, y: 9pt), width: 100%, radius: 2pt,
      kv-table(get(d, "summary"), label-width: 30mm))
  }
  v(4mm)
}

#let _cover(d, b, lang, accent) = page(
  margin: (x: 25mm, top: 30mm, bottom: 25mm),
  header: none, footer: none,
  background: place(left + top, rect(width: 8mm, height: 100%, fill: accent)),
)[
  #brand-mark(b, height: 14mm, name-size: 14pt)
  #v(1fr)
  #set par(justify: false)
  #if filled(get(d, "number")) {
    text(size: 10pt, fill: colors.muted, md(get(d, "number")))
    v(2mm)
  }
  #text(size: 32pt, weight: "semibold", fill: colors.ink, md(get(d, "title")))
  #if filled(get(d, "subtitle")) {
    v(4mm)
    text(size: 15pt, fill: colors.muted, md(get(d, "subtitle")))
  }
  #v(10mm)
  #line(length: 30mm, stroke: 2pt + accent)
  #v(1fr)
  #set text(size: 10pt)
  #let rows = ()
  #if filled(get(d, "author")) { rows.push((t(lang, "author"), get(d, "author"))) }
  #if filled(get(d, "date")) { rows.push((t(lang, "date"), fmt-date(get(d, "date"), lang))) }
  #if filled(get(d, "version")) { rows.push((t(lang, "version"), str(get(d, "version")))) }
  #if filled(get(d, "status")) { rows.push((t(lang, "status"), get(d, "status"))) }
  #kv-table(rows.map(((k, v)) => (label: k, value: v)), label-width: 24mm)
  #if filled(b.name) {
    v(8mm)
    text(size: 8.5pt, fill: colors.muted, {
      md(b.name)
      if filled(b.address) { linebreak(); lines(b.address) }
    })
  }
]

#let _revisions(revs, lang) = {
  let list = as-list(revs)
  if list.len() == 0 { return }
  block(above: 0.4em, below: 1.4em, breakable: false)[
    #text(size: 9pt, weight: "semibold", t(lang, "revisions"))
    #v(0.3em)
    #set text(size: 8.5pt)
    #table(
      columns: (auto, auto, auto, 1fr),
      stroke: (x, y) => (top: if y == 0 { 0.8pt + colors.ink } else if y == 1 { 0.5pt + colors.ink } else { 0.4pt + colors.rule }, bottom: if y == list.len() { 0.8pt + colors.ink }),
      inset: (x: 5pt, y: 4.5pt),
      table.header(..(t(lang, "version"), t(lang, "date"), t(lang, "author"), t(lang, "change")).map(x => text(weight: "semibold", x))),
      ..list.map(r => (
        str(get(r, "version", default: "")),
        fmt-date(get(r, "date"), lang, short: true),
        md(get(r, "author", default: "")),
        md(get(r, "change", default: get(r, "note", default: ""))),
      )).flatten().map(x => if x == none { [] } else { x })
    )
  ]
}

#let template(data: (:), brand: (:), base: "", body) = {
  let d = data
  check-keys(d, _fields, "the front matter")
  require(d, "title", "the front matter")

  let lang = get(d, "lang", default: "en")
  let b = brand-info(brand)
  let accent = if filled(get(d, "accent")) { rgb(get(d, "accent")) } else { b.accent }
  let font = get(d, "font", default: b.font)
  let size = if filled(get(d, "font-size")) { eval(str(get(d, "font-size"))) } else { 10.5pt }
  let numbered = get(d, "numbered", default: true)
  let paper = get(d, "paper", default: "a4")
  let header = get(d, "header", default: (:))
  let status = get(d, "status")
  let mark = if filled(get(d, "watermark")) {
    get(d, "watermark")
  } else if status != none and lower(str(status)) == "draft" {
    t(lang, "draft")
  } else if get(d, "confidential") == true {
    t(lang, "confidential")
  }

  set document(title: plain(get(d, "title")), author: plain(get(d, "author")))
  set text(font: font-stack(font, fonts.sans), size: size, lang: lang, fill: colors.ink)
  set par(justify: get(d, "justify", default: false), leading: 0.72em, spacing: 1.05em)
  pm-lang.update(lang)
  pm-accent.update(accent)

  if get(d, "cover", default: false) == true { _cover(d, b, lang, accent) }

  let page-word = t(lang, "page")
  let of-word = t(lang, "of")
  set page(
    paper: paper,
    margin: (x: 26mm, top: 26mm, bottom: 24mm),
    header-ascent: 35%,
    background: if mark != none { watermark(mark) },
    header: context {
      if counter(page).get().first() > 1 {
        let l = get(header, "left", default: md(get(d, "title")))
        let r = get(header, "right", default: if filled(get(d, "number")) { md(get(d, "number")) } else { md(b.name) })
        _header-line(md(l), md(r))
      }
    },
    footer: context {
      set text(size: 8pt, fill: colors.muted)
      let left-part = if filled(get(d, "footer")) { md(get(d, "footer")) } else if get(d, "confidential") == true { upper(t(lang, "confidential")) }
      grid(columns: (1fr, auto),
        left-part,
        [#page-word #counter(page).display() #of-word #counter(page).final().first()])
    },
  )
  if get(d, "cover", default: false) == true { counter(page).update(1) }

  // ---- headings
  set heading(numbering: if numbered { "1.1" } else { none })
  show heading: it => {
    let num = if it.numbering != none {
      text(fill: accent, counter(heading).display(it.numbering))
      h(0.7em)
    }
    set par(justify: false)
    if it.level == 1 {
      block(above: 1.9em, below: 0.9em, sticky: true,
        text(size: 1.32em, weight: "semibold", num + it.body))
    } else if it.level == 2 {
      block(above: 1.5em, below: 0.7em, sticky: true,
        text(size: 1.08em, weight: "semibold", num + it.body))
    } else {
      block(above: 1.3em, below: 0.6em, sticky: true,
        text(size: 1em, weight: "semibold", style: "italic", num + it.body))
    }
  }

  // ---- figures, tables, code, quotes, lists
  set figure(gap: 0.8em)
  set figure.caption(separator: ". ")
  show figure.where(kind: table): set figure(supplement: t(lang, "table"))
  show figure.where(kind: image): set figure(supplement: t(lang, "figure"))
  show figure.caption: set text(size: 0.88em, fill: colors.muted)
  show figure.caption: it => {
    text(weight: "semibold", fill: colors.ink, it.supplement + " " + it.counter.display(it.numbering) + it.separator)
    it.body
  }
  show: markdown-tables.with(accent: accent)

  show raw.where(block: true): it => block(width: 100%, fill: colors.fill, inset: (x: 10pt, y: 8pt), radius: 2pt, {
    set par(leading: 0em, justify: false)
    set text(font: fonts.mono, size: 0.85em, top-edge: "ascender", bottom-edge: "descender")
    it
  })
  show raw.where(block: false): it => box(fill: colors.fill, inset: (x: 2.5pt), outset: (y: 2.5pt), radius: 1.5pt,
    text(font: fonts.mono, size: 0.88em, it))
  show quote.where(block: true): it => block(
    above: 1.1em, below: 1.1em, inset: (left: 12pt, y: 2pt),
    stroke: (left: 1.5pt + colors.rule), text(fill: colors.muted, it.body))
  set list(indent: 0.4em, body-indent: 0.6em, spacing: 0.75em, marker: (text(fill: accent, "•"), text(fill: accent, "–")))
  set enum(indent: 0.4em, body-indent: 0.6em, spacing: 0.75em)
  set terms(separator: [: ], hanging-indent: 1.4em)
  show link: it => if type(it.dest) == str { text(fill: accent, it) } else { it }
  set footnote.entry(separator: line(length: 22%, stroke: 0.5pt + colors.rule), gap: 0.5em)
  show footnote.entry: set text(size: 8.5pt)

  // ---- opening
  if get(d, "cover", default: false) != true { _title-block(d, b, lang, accent) }
  if filled(get(d, "revisions")) { _revisions(get(d, "revisions"), lang) }
  if get(d, "toc", default: false) == true {
    show outline.entry.where(level: 1): set text(weight: "semibold")
    block(below: 1.6em, outline(
      title: text(size: 1.1em, weight: "semibold", t(lang, "contents")),
      depth: get(d, "toc-depth", default: 2),
      indent: auto,
    ))
  }

  body

  if filled(get(d, "signatures")) {
    v(10mm)
    signatures(get(d, "signatures"), base: base, heading: md(get(d, "signatures-heading")))
  }
}
