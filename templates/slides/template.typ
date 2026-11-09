// pressmark — template "slides"
// 16:9 presentations from Markdown. See templates/slides/README.md.
//
//   front matter      → title slide (turn off with `title-slide: false`)
//   # Heading         → section slide (accent background)
//   ## Heading        → content slide with that title
//   ---               → content slide without a title
//   {.center}         → on a heading: centre the slide's content
//   {.bleed}          → on a heading: the slide's image fills the slide
//   ::: notes         → speaker notes (left out of the PDF)
//   :::: columns / ::: column, ::: stat, ::: note … work as in documents.

#import "../_shared/core.typ": *
#import "../_shared/components.typ": *

#let _fields = (
  "template", "brand", "output", "lang", "title", "subtitle", "author", "date",
  "theme", "accent", "font", "font-size", "footer", "title-slide", "numbers",
  "aspect",
)

#let _sizes = (
  "16:9": (width: 33.867cm, height: 19.05cm),
  "4:3": (width: 25.4cm, height: 19.05cm),
)
#let _margin = (x: 2cm, top: 1.55cm, bottom: 1.85cm)

/// Kind and classes of the slide that starts on the current page.
#let _slide-here() = {
  let p = here().page()
  let marks = query(<pm-slide>).filter(m => m.location().page() == p)
  if marks.len() > 0 { marks.first().value } else { (kind: "continued", classes: ()) }
}

/// Called by the Markdown body for every slide (see filters/pressmark.lua).
#let slide(kind: "content", classes: (), body) = {
  pagebreak(weak: true)
  [#metadata((kind: kind, classes: classes)) <pm-slide>]
  if kind == "section" {
    v(1fr)
    set text(fill: white)
    body
    v(1.2fr)
  } else if "bleed" in classes {
    context {
      show figure: it => it.body
      show figure.caption: none
      // The rebuilt image has the page's width; that stops the recursion.
      show image: im => if im.width == page.width { im } else {
        place(top + left, dx: -_margin.x, dy: -_margin.top,
          box(width: page.width, height: page.height, clip: true,
            image(im.source, width: page.width, height: page.height, fit: "cover")))
      }
      // Image first, then the title on top of it.
      { show heading: none; body }
      {
        show image: none
        show figure: none
        show heading.where(level: 2): it => place(bottom + left, dy: 0.4cm,
          box(fill: black.transparentize(35%), inset: (x: 14pt, y: 10pt), radius: 3pt,
            text(fill: white, size: 26pt, weight: "semibold", it.body)))
        body
      }
    }
  } else if "center" in classes {
    show heading.where(level: 2): it => align(center, block(below: 0.8em, text(size: 30pt, weight: "semibold", it.body)))
    v(1fr)
    align(center, body)
    v(1.2fr)
  } else {
    body
  }
}

#let template(data: (:), brand: (:), base: "", body) = {
  let d = data
  check-keys(d, _fields, "the front matter")

  let lang = get(d, "lang", default: "en")
  let b = brand-info(brand)
  let accent = if filled(get(d, "accent")) { rgb(get(d, "accent")) } else { b.accent }
  let font = get(d, "font", default: b.font)
  let size = if filled(get(d, "font-size")) { eval(str(get(d, "font-size"))) } else { 20pt }
  let dark = get(d, "theme", default: "light") == "dark"
  let bg = if dark { rgb("#14171c") } else { white }
  let ink = if dark { rgb("#f1f3f5") } else { colors.ink }
  let muted = if dark { rgb("#a3abb4") } else { colors.muted }
  let dims = _sizes.at(str(get(d, "aspect", default: "16:9")), default: _sizes.at("16:9"))
  let footer-text = get(d, "footer", default: get(d, "title"))
  let numbers = get(d, "numbers", default: true)

  set document(title: plain(get(d, "title", default: "Slides")), author: plain(get(d, "author")))
  set text(font: font-stack(font, fonts.sans), size: size, lang: lang, fill: ink)
  set par(justify: false, leading: 0.6em, spacing: 0.9em)
  pm-lang.update(lang)
  pm-accent.update(accent)

  set page(
    width: dims.width, height: dims.height,
    margin: _margin,
    fill: bg,
    background: context {
      let s = _slide-here()
      if s.kind == "section" { rect(width: 100%, height: 100%, fill: accent) }
      else if s.kind == "title" { place(left + top, rect(width: 0.45cm, height: 100%, fill: accent)) }
    },
    footer: context {
      let s = _slide-here()
      if s.kind in ("title", "section") or "bleed" in s.classes { return }
      set text(size: 10pt, fill: muted)
      grid(columns: (1fr, auto),
        if footer-text != none { md(footer-text) },
        if numbers [#counter(page).display() / #counter(page).final().first()])
    },
  )

  // ---- typography inside slides
  show heading.where(level: 1): it => block(text(size: 42pt, weight: "semibold", fill: white, it.body))
  show heading.where(level: 2): it => block(below: 0.9em, text(size: 30pt, weight: "semibold", it.body))
  show heading.where(level: 3): it => block(above: 0.9em, below: 0.5em, text(size: 1em, weight: "semibold", fill: accent, it.body))
  set list(indent: 0.2em, body-indent: 0.55em, spacing: 0.8em, marker: (text(fill: accent, "•"), text(fill: accent, "–")))
  set enum(indent: 0.2em, body-indent: 0.55em, spacing: 0.8em)
  show quote.where(block: true): it => block(inset: (left: 18pt), stroke: (left: 3pt + accent),
    text(size: 1.35em, style: "italic", it.body))
  show raw.where(block: true): it => block(width: 100%, fill: if dark { rgb("#1f242b") } else { colors.fill },
    inset: 12pt, radius: 3pt, text(font: fonts.mono, size: 0.75em, it))
  show figure: set figure(gap: 0.5em)
  show figure.caption: set text(size: 0.65em, fill: muted)
  show image: set image(fit: "contain")
  show link: it => if type(it.dest) == str { text(fill: accent, it) } else { it }
  show: markdown-tables.with(accent: accent)
  show table: set text(size: 0.9em)
  set table(inset: (x: 9pt, y: 8pt))

  // ---- title slide
  if get(d, "title-slide", default: true) != false and filled(get(d, "title")) {
    [#metadata((kind: "title", classes: ())) <pm-slide>]
    let mark = if filled(b.logo) { image(b.logo, height: 1.1cm) } else if filled(b.name) { text(size: 14pt, weight: "semibold", md(b.name)) }
    if mark != none { mark }
    v(1fr)
    block(width: 85%, { set par(leading: 0.35em); text(size: 46pt, weight: "semibold", md(get(d, "title"))) })
    if filled(get(d, "subtitle")) {
      v(0.4em)
      text(size: 24pt, fill: muted, md(get(d, "subtitle")))
    }
    v(1.2em)
    let meta = (get(d, "author"), fmt-date(get(d, "date"), lang)).filter(filled).map(md)
    if meta.len() > 0 { text(size: 16pt, fill: muted, meta.join(h(0.6em) + sym.dot.c + h(0.6em))) }
    v(0.6fr)
  }

  body
}
