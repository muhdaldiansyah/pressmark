// pressmark — template "letter"
// Formal letters, cover letters, statements and notices.
// Source: Markdown body with YAML front matter. See templates/letter/README.md.
//
// Two conventions, picked by `lang` (override with `style`):
//   id  semi-block: Nomor/Lampiran/Hal on the left, place and date on the
//       right, "Yth." recipient, signature on the right, Tembusan at the end.
//   en  block: everything flush left, date, recipient, Subject, Dear …,
//       Sincerely, Enclosures, cc.
// Two senders, picked by `mode` (default: organization when a brand exists):
//   organization  letterhead from brand.yaml (left or centred)
//   personal      name and contact line, matching the cv template

#import "../_shared/core.typ": *
#import "../_shared/components.typ": *

#let _fields = (
  "template", "brand", "output", "lang",
  "mode", "letterhead", "style", "sender",
  "place", "date", "number", "attachment", "subject", "reference",
  "recipient", "salutation", "closing", "signers", "signer",
  "cc", "enclosures", "font", "font-size", "accent", "justify", "paper",
)

// ---------------------------------------------------------------- headers

#let _letterhead-left(b, accent, lang) = {
  grid(
    columns: (auto, 1fr),
    column-gutter: 8mm,
    align: (left + horizon, right + horizon),
    brand-mark(b, height: 13mm, name-size: 16pt),
    {
      set text(size: 8pt, fill: colors.muted)
      set par(spacing: 0.3em, leading: 0.45em)
      if filled(b.address) { lines(b.address) }
      let c = contact-items(b)
      if c.len() > 0 { linebreak(); c.join(h(0.4em) + sym.dot.c + h(0.4em)) }
      if filled(b.tax-id) { linebreak(); [#t(lang, "tax-id") #b.tax-id] }
    },
  )
  v(3mm)
  line(length: 100%, stroke: 1.2pt + accent)
}

#let _letterhead-center(b, accent) = context {
  // Classic Indonesian "kop surat": square mark on the left, centred name
  // and address, double rule. An equal empty column keeps the text centred.
  let logo = if filled(b.icon) { image(b.icon, height: 19mm) }
  let w = if logo != none { measure(logo).width } else { 0pt }
  grid(
    columns: (w, 1fr, w),
    column-gutter: 4mm,
    align: (left + horizon, center + horizon, right),
    logo,
    {
      set par(spacing: 0.35em, leading: 0.45em)
      text(size: 15pt, weight: "bold", tracking: 0.03em, upper(md(b.name)))
      if filled(b.tagline) { linebreak(); text(size: 9.5pt, md(b.tagline)) }
      set text(size: 8.5pt, fill: colors.muted)
      if filled(b.address) { linebreak(); as-list(b.address).map(md).join(", ") }
      let c = contact-items(b)
      if c.len() > 0 { linebreak(); c.join(h(0.4em) + sym.dot.c + h(0.4em)) }
    },
    [],
  )
  v(2.5mm)
  line(length: 100%, stroke: 2pt + colors.ink)
  v(-0.75em)
  line(length: 100%, stroke: 0.6pt + colors.ink)
}

#let _personal-header(s, accent) = {
  if not filled(get(s, "name")) { return }
  set par(spacing: 0.4em)
  text(size: 20pt, weight: "semibold", md(get(s, "name")))
  if filled(get(s, "headline")) { linebreak(); text(size: 10.5pt, fill: accent, md(get(s, "headline"))) }
  let parts = ()
  if filled(get(s, "address")) { parts.push(as-list(get(s, "address")).map(md).join(", ")) }
  parts += contact-items((phone: get(s, "phone"), email: get(s, "email"), website: get(s, "website")))
  if parts.len() > 0 {
    v(0.4em)
    text(size: 8.5pt, fill: colors.muted, parts.join(h(0.4em) + sym.dot.c + h(0.4em)))
  }
  v(3mm)
  line(length: 100%, stroke: 0.8pt + accent)
}

// ---------------------------------------------------------------- parts

#let _recipient(r, lang) = {
  if r == none { return }
  let rows = if type(r) == dictionary {
    (get(r, "name"), get(r, "title"), get(r, "org")) + as-list(get(r, "address")) + (get(r, "at"),)
  } else {
    as-list(r)
  }
  rows = rows.filter(filled)
  if rows.len() == 0 { return }
  set par(spacing: 0.4em, leading: 0.55em)
  if lang == "id" {
    grid(columns: (auto, 1fr), column-gutter: 0.35em, row-gutter: 0.55em,
      [#t(lang, "dear")], rows.map(md).join(linebreak()))
  } else {
    rows.map(md).join(linebreak())
  }
}

#let _number-block(d, lang) = {
  let rows = ()
  if filled(get(d, "number")) { rows.push((t(lang, "number"), md(get(d, "number")))) }
  if filled(get(d, "attachment")) { rows.push((t(lang, "attachment"), md(get(d, "attachment")))) }
  if filled(get(d, "subject")) { rows.push((t(lang, "subject"), text(weight: "semibold", md(get(d, "subject"))))) }
  if rows.len() == 0 { return [] }
  grid(columns: (auto, auto, 1fr), column-gutter: 0.5em, row-gutter: 0.55em,
    ..rows.map(((k, v)) => (k, [:], v)).flatten())
}

#let _signer-block(s, lang, base, closing, style) = {
  set par(spacing: 0.45em, leading: 0.55em)
  block(breakable: false, {
    if closing != none { closing; linebreak() }
    // Indonesian letters put the position above the signature.
    if style == "id" and filled(get(s, "title")) { md(get(s, "title")) + [,] }
    let sig = get(s, "signature")
    box(height: 22mm, width: 100%, if filled(sig) {
      place(horizon + left, image(resolve(base, sig), height: 19mm))
    })
    linebreak()
    if style == "id" {
      text(weight: "semibold", underline(offset: 2pt, md(get(s, "name", default: ""))))
    } else {
      text(weight: "semibold", md(get(s, "name", default: "")))
      if filled(get(s, "title")) { linebreak(); md(get(s, "title")) }
    }
    if filled(get(s, "id")) { linebreak(); text(fill: colors.muted, md(get(s, "id"))) }
  })
}

#let _list-after(label, items, lang, numbered) = {
  let list = as-list(items).filter(filled)
  if list.len() == 0 { return }
  set text(size: 0.92em)
  set par(spacing: 0.45em)
  block(above: 1.4em, breakable: false, {
    label
    if numbered and list.len() > 1 {
      linebreak()
      enum(tight: true, indent: 0em, ..list.map(md))
    } else {
      [ ]
      list.map(md).join(", ")
    }
  })
}

// ---------------------------------------------------------------- template

#let template(data: (:), brand: (:), base: "", body) = {
  let d = data
  check-keys(d, _fields, "the front matter")

  let lang = get(d, "lang", default: "en")
  let b = brand-info(brand)
  let accent = if filled(get(d, "accent")) { rgb(get(d, "accent")) } else { b.accent }
  let font = get(d, "font", default: b.font)
  let size = if filled(get(d, "font-size")) { eval(str(get(d, "font-size"))) } else { 10.5pt }
  let sender = get(d, "sender")
  let mode = get(d, "mode", default: if filled(sender) or not filled(b.name) { "personal" } else { "organization" })
  if mode == "personal" and not filled(sender) {
    sender = (name: b.name, address: b.address, phone: b.phone, email: b.email, website: b.website)
  }
  let style = get(d, "style", default: if lang == "id" { "semi-block" } else { "block" })
  let convention = if lang == "id" { "id" } else { "en" }
  let signers = if filled(get(d, "signers")) { as-list(get(d, "signers")) }
    else if filled(get(d, "signer")) { (get(d, "signer"),) }
    else if mode == "organization" and filled(b.signer) { (b.signer,) }
    else if filled(sender) { ((name: get(sender, "name")),) }
    else { () }
  // Signer images from brand.yaml are relative to the brand folder.
  let sig-base = if not filled(get(d, "signers")) and not filled(get(d, "signer")) and mode == "organization" { b.base } else { base }
  let closing = get(d, "closing", default: t(lang, if mode == "personal" { "closing-personal" } else { "closing" }))
  let rcpt = get(d, "recipient")
  let rcpt-name = if type(rcpt) == dictionary { get(rcpt, "name") } else { as-list(rcpt).at(0, default: none) }
  let date = fmt-date(get(d, "date", default: "today"), lang)
  let place-date = if filled(get(d, "place")) { md(get(d, "place")) + [, ] + date } else { date }

  set document(title: plain(get(d, "subject", default: "Letter")), author: plain(if mode == "personal" { get(sender, "name") } else { b.name }))
  set text(font: font-stack(font, fonts.sans), size: size, lang: lang, fill: colors.ink)
  set par(justify: get(d, "justify", default: false), leading: 0.72em, spacing: 1.3em)
  pm-lang.update(lang)
  pm-accent.update(accent)

  set page(
    paper: get(d, "paper", default: "a4"),
    margin: (left: 25mm, right: 22mm, top: 18mm, bottom: 22mm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8pt, fill: colors.muted)
        grid(columns: (1fr, auto),
          [#if rcpt-name != none { md(rcpt-name) + [ · ] }#date],
          [#t(lang, "page") #counter(page).display()])
        v(-0.4em)
        line(length: 100%, stroke: 0.4pt + colors.rule)
      }
    },
  )
  show link: it => if type(it.dest) == str { text(fill: accent, it) } else { it }
  set list(indent: 0.4em, body-indent: 0.6em, spacing: 0.7em, marker: text(fill: accent, "•"))
  set enum(indent: 0.4em, body-indent: 0.6em, spacing: 0.7em)
  show: markdown-tables.with(accent: accent)

  // ---- sender
  if mode == "personal" { _personal-header(sender, accent) }
  else {
    let lh = get(d, "letterhead", default: "left")
    if lh == "center" { _letterhead-center(b, accent) }
    else if lh != "none" { _letterhead-left(b, accent, lang) }
  }
  v(7mm)

  // ---- date, number, recipient
  if convention == "id" {
    if style == "semi-block" {
      grid(columns: (1fr, auto), column-gutter: 8mm, _number-block(d, lang), place-date)
    } else {
      place-date
      v(0.6em)
      _number-block(d, lang)
    }
    v(7mm)
    _recipient(rcpt, lang)
    v(7mm)
    md(get(d, "salutation", default: t(lang, "salutation")))
  } else {
    if filled(get(d, "number")) { text(fill: colors.muted)[#t(lang, "reference"): #md(get(d, "number"))]; linebreak() }
    if style == "semi-block" { align(right, place-date) } else { place-date }
    v(7mm)
    _recipient(rcpt, lang)
    v(6mm)
    if filled(get(d, "subject")) {
      text(weight: "semibold")[#t(lang, "subject"): #md(get(d, "subject"))]
      v(5mm)
    }
    let greeting = get(d, "salutation", default: if rcpt-name != none { t(lang, "dear") + " " + str(rcpt-name) + "," } else { t(lang, "salutation") })
    md(greeting)
  }
  v(0.4em)

  // ---- body
  body

  // ---- closing and signatures
  v(6mm)
  let blocks = signers.enumerate().map(((i, s)) => _signer-block(s, lang, sig-base, if i == 0 or convention == "id" { md(closing) }, convention))
  if convention == "id" and signers.len() > 1 { blocks = signers.map(s => _signer-block(s, lang, sig-base, none, convention)) }
  let sig-grid = grid(columns: (62mm,) * calc.max(blocks.len(), 1), column-gutter: 12mm, ..blocks)
  if convention == "id" and signers.len() > 1 { block(breakable: false, { md(closing); v(0.3em); sig-grid }) }
  else if style == "semi-block" { align(right, block(width: 62mm * blocks.len() + 12mm * (blocks.len() - 1), align(left, sig-grid))) }
  else { sig-grid }

  // ---- enclosures and copies
  if convention == "en" {
    _list-after([#t(lang, "attachment")s:], get(d, "enclosures"), lang, false)
  }
  _list-after([#t(lang, "cc")#if convention == "en" [:] else [:]], get(d, "cc"), lang, convention == "id")
}
