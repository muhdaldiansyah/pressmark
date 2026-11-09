// pressmark — shared components
// Building blocks used by several templates, plus the functions that
// Markdown bodies call (the pandoc filter emits calls to callout, appendix,
// cols, stat and horizontalrule). Templates set `pm-lang` and `pm-accent`
// so these render correctly inside an included body.

#import "core.typ": *

#let pm-lang = state("pm-lang", "en")
#let pm-accent = state("pm-accent", colors.accent)

// ---------------------------------------------------------------- body calls

#let horizontalrule = block(
  above: 1.2em, below: 1.2em, width: 100%,
  line(length: 100%, stroke: 0.5pt + colors.rule),
)

#let _callout-color(kind, accent) = (
  note: accent, tip: colors.good, warning: colors.warn,
  important: colors.bad, caution: colors.bad,
).at(kind, default: accent)

/// Highlighted note. kind: note | tip | warning | important.
#let callout(kind: "note", title: none, body) = context {
  let c = _callout-color(kind, pm-accent.get())
  let label = if title != none { title } else { t(pm-lang.get(), kind) }
  block(
    width: 100%, breakable: true, above: 1.1em, below: 1.1em,
    fill: c.lighten(93%),
    stroke: (left: 2.5pt + c),
    inset: (left: 11pt, right: 10pt, y: 8pt),
    radius: (right: 2pt),
  )[
    #text(size: 0.8em, weight: "semibold", fill: c, tracking: 0.04em, upper(label))
    #v(0.15em, weak: true)
    #set par(spacing: 0.7em)
    #body
  ]
}

/// Lettered appendix headings (A, A.1, …) for everything inside.
#let appendix(body) = {
  counter(heading).update(0)
  set heading(numbering: "A.1", supplement: context t(pm-lang.get(), "appendix"))
  body
}

/// Side-by-side columns of equal width.
#let cols(..children) = {
  let items = children.pos()
  grid(columns: (1fr,) * calc.max(items.len(), 1), column-gutter: 2em, ..items)
}

/// Big figure with an explanation underneath.
#let stat(value, ..rest) = context {
  let c = pm-accent.get()
  block(above: 1em, below: 1em)[
    #text(size: 2.6em, weight: "bold", fill: c, value)
    #v(0.3em, weak: true)
    #text(fill: colors.muted, rest.pos().join())
  ]
}

// ---------------------------------------------------------------- pieces

/// Label/value pairs from a YAML mapping or a list of {label, value}.
#let kv-table(pairs, label-width: auto, size: 1em) = {
  let rows = if type(pairs) == dictionary {
    pairs.pairs()
  } else {
    as-list(pairs).map(p => (get(p, "label"), get(p, "value")))
  }
  if rows.len() == 0 { return }
  grid(
    columns: (label-width, 1fr),
    column-gutter: 1.2em,
    row-gutter: 0.55em,
    ..rows.map(((k, v)) => (
      text(size: size * 0.92, fill: colors.muted, md(k)),
      text(size: size, md(v)),
    )).flatten()
  )
}

/// Logo if the brand has one, otherwise the name as text.
#let brand-mark(b, height: 12mm, name-size: 14pt) = {
  if filled(b.logo) {
    image(b.logo, height: height)
  } else if filled(b.name) {
    text(size: name-size, weight: "semibold", md(b.name))
  }
}

/// Faint diagonal text behind the page (DRAFT, CONFIDENTIAL, …).
#let watermark(label) = place(center + horizon, rotate(-38deg,
  text(size: 92pt, weight: "bold", fill: colors.ink.transparentize(93%), tracking: 0.06em, upper(label))))

/// Rubber-stamp style status mark (LUNAS / PAID, DRAFT, …).
#let stamp(label, color) = rotate(-12deg, reflow: false, box(
  stroke: 1.6pt + color, inset: (x: 9pt, y: 5pt), radius: 3pt,
  text(size: 15pt, weight: "bold", fill: color, tracking: 0.12em, upper(label)),
))

/// Signature blocks for one or more signers, laid out side by side.
/// signer: {name, title, id, org, signature (image path), date}
/// `heading` goes above each block (e.g. "Hormat kami,"), `base` resolves images.
#let signatures(signers, base: "", heading: none, align-to: left, width: 62mm) = {
  let list = as-list(signers)
  if list.len() == 0 { return }
  let one(s) = block(width: width, breakable: false)[
    #set par(justify: false, spacing: 0.5em)
    #if filled(get(s, "heading")) { md(get(s, "heading")) } else if heading != none { heading }
    #if filled(get(s, "title-above")) [ \ #md(get(s, "title-above")) ]
    #v(0.4em)
    #box(height: 20mm, width: 100%, {
      let sig = get(s, "signature")
      if filled(sig) { place(bottom + left, image(resolve(base, sig), height: 18mm)) }
    })
    #v(0.2em)
    #line(length: 100%, stroke: 0.5pt + colors.ink)
    #v(0.1em)
    #text(weight: "semibold", md(get(s, "name", default: "")))
    #if filled(get(s, "title")) [ \ #text(fill: colors.muted, md(get(s, "title"))) ]
    #if filled(get(s, "org")) [ \ #text(fill: colors.muted, md(get(s, "org"))) ]
    #if filled(get(s, "id")) [ \ #text(fill: colors.muted, md(get(s, "id"))) ]
  ]
  let per-row = calc.min(list.len(), 3)
  align(align-to, grid(
    columns: (width,) * per-row,
    column-gutter: 14mm,
    row-gutter: 10mm,
    ..list.map(one)
  ))
}

// ---------------------------------------------------------------- tables

/// Plain text of a piece of content (for measuring cell lengths).
#let _plain(c) = {
  if c == none { return "" }
  if type(c) == str { return c }
  if c.has("text") { return c.text }
  if c.has("children") { return c.children.map(_plain).fold("", (a, b) => a + b) }
  if c.has("body") { return _plain(c.body) }
  if c.has("child") { return _plain(c.child) }
  ""
}

/// Show rules for tables coming from Markdown (pandoc wraps each table in
/// figure(align(center)[table(...)])): full width, light horizontal rules,
/// bold header, vertically centred cells, tabular figures, breakable.
#let markdown-tables(body, accent: colors.accent) = {
  show figure.where(kind: table): set block(breakable: true)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): it => {
    let tbl = if it.body.func() == align { it.body.body } else { it.body }
    if tbl.func() != table { return it }
    let f = tbl.fields()
    let cells = f.remove("children")
    let has-head = cells.len() > 0 and cells.first().func() == table.header
    // `columns: n` from short pipe tables → natural widths, last column fills.
    // Typst stores `columns: n` as n × auto.
    if type(f.columns) == int and f.columns > 0 {
      f.columns = (auto,) * f.columns
    }
    // Natural widths: when every cell is short (a grid of symbols, a score
    // table) keep the table compact and centred; otherwise stretch the last
    // column so the table spans the text width.
    let compact = false
    if type(f.columns) == array and f.columns.len() > 0 and f.columns.all(c => c == auto) {
      // Header rows hold their cells as children; measure cell by cell.
      let leaves = cells.map(c => if c.func() == table.header { c.children } else { (c,) }).flatten()
      let longest = calc.max(0, ..leaves.map(c => _plain(c).clusters().len()))
      compact = longest <= 4
      if not compact { f.columns = (auto,) * (f.columns.len() - 1) + (1fr,) }
    }
    let cols = if type(f.at("align", default: auto)) == array { f.align } else { (auto,) }
    f.insert("align", (x, y) => {
      let a = cols.at(calc.rem(x, cols.len()))
      (if a == auto { left } else { a }) + horizon
    })
    f.insert("stroke", (x, y) => (
      top: if y == 0 { 0.9pt + colors.ink } else if has-head and y == 1 { 0.6pt + colors.ink } else { 0.4pt + colors.rule },
    ))
    let caption = it.caption
    set align(left)
    block(width: 100%, above: 1.1em, below: 1.1em, breakable: true, {
      if caption != none {
        align(left, block(below: 0.6em, sticky: true, text(size: 0.88em, caption)))
      }
      show table.cell.where(y: 0): set text(weight: "semibold") if has-head
      if compact {
        align(center, block(breakable: true, stroke: (bottom: 0.9pt + colors.ink), table(..f, ..cells)))
      } else {
        block(width: 100%, breakable: true, stroke: (bottom: 0.9pt + colors.ink), table(..f, ..cells))
      }
    })
  }
  set table(inset: (x: 6pt, y: 5.5pt))
  show table: set text(size: 0.92em, number-width: "tabular")
  show table: set par(justify: false, leading: 0.55em, spacing: 0.6em)
  show table.hline: none
  body
}
