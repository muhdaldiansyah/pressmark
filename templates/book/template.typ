// pressmark — template "book"
// Long-form prose: book chapters and essays, typeset for reading.
// Source: one Markdown file per chapter, YAML front matter. See README.md.
//
// 13×19 cm by default, EB Garamond, justified and hyphenated, indented
// paragraphs with no space between them, a chapter opening page
// ("BAB II", italic title, attribution) with a drop cap, running heads
// (book title on the left page, chapter title on the right) and page
// numbers at the outer edge; the opening page has its number centred below.

#import "../_shared/core.typ": *
#import "../_shared/components.typ": *

// Typography and page settings shared by a single chapter and a whole book.
#let _setting-fields = (
  "lang", "size", "font", "font-size", "leading", "indent", "justify",
  "opener", "running-head", "chapter-label", "numbering", "accent",
)
// A chapter file (also valid inside a book project; book-level values win).
#let _fields = (
  "template", "brand", "output", "lang",
  "book", "chapter", "title", "subtitle", "attribution", "author", "first-page",
) + _setting-fields
// A book project file (book.yaml).
#let _book-fields = (
  "template", "brand", "output", "epub", "cover", "chapters",
  "title", "subtitle", "author", "publisher", "year", "toc", "toc-title",
) + _setting-fields

#let _sizes = (
  "13x19": (130mm, 190mm, (inside: 17mm, outside: 14mm, top: 19mm, bottom: 18mm)),
  "a5": (148mm, 210mm, (inside: 19mm, outside: 15mm, top: 20mm, bottom: 20mm)),
  "6x9": (6in, 9in, (inside: 20mm, outside: 15mm, top: 20mm, bottom: 20mm)),
  "a4": (210mm, 297mm, (inside: 30mm, outside: 25mm, top: 25mm, bottom: 25mm)),
)

#let pm-opener = state("pm-book-opener", "dropcap")
#let pm-leading = state("pm-book-leading", 0.72em)
#let pm-measure = state("pm-book-measure", 100mm)

/// Section break for `---` in the body: a centred asterism.
#let horizontalrule = block(above: 1.2em, below: 1.2em, width: 100%,
  align(center, text(tracking: 0.5em, [\*\*\*])))

// ---------------------------------------------------------------- opener

/// Split a paragraph's content into word and space tokens.
#let _tokens(body) = {
  let kids = if body.has("children") { body.children } else { (body,) }
  let out = ()
  for k in kids {
    if k.func() == parbreak { continue }
    if k.func() == text {
      for (i, w) in k.text.split(" ").enumerate() {
        if i > 0 { out.push([ ]) }
        if w != "" { out.push(w) }
      }
    } else {
      out.push(k)
    }
  }
  // The filter's #opener[ … ] adds a newline (a space) at both ends.
  let is-space(t) = type(t) != str and t.func() == [ ].func()
  while out.len() > 0 and is-space(out.first()) { let _ = out.remove(0) }
  while out.len() > 0 and is-space(out.last()) { let _ = out.pop() }
  out
}

#let _is-word(t) = type(t) == str

/// First paragraph of a chapter. The Markdown filter wraps it in #opener[…].
///   dropcap    two-line initial, first words in small caps
///   smallcaps  first words in small caps
///   plain      nothing special (but never indented)
#let opener(body, lead: 3, lines: 2) = context {
  let style = pm-opener.get()
  let tokens = _tokens(body)
  if style == "plain" or tokens.len() == 0 or not _is-word(tokens.first()) {
    return par(first-line-indent: 0pt, body)
  }

  // Initial letter (keep an opening quote with it) and the lead-in words.
  let first = tokens.first().clusters()
  let n-init = if first.first() in ("\"", "“", "‘", "'", "(", "«") and first.len() > 1 { 2 } else { 1 }
  let initial = first.slice(0, n-init).join()
  let rest-first = first.slice(n-init).join()

  let words = 0
  let shaped = ()
  for (i, t) in tokens.enumerate() {
    let piece = if i == 0 { if style == "dropcap" { rest-first } else { tokens.first() } } else { t }
    if _is-word(t) and words < lead {
      words += 1
      shaped.push(smallcaps(piece))
    } else if _is-word(piece) {
      shaped.push(piece)
    } else {
      shaped.push(piece)
    }
  }
  if style != "dropcap" { return par(first-line-indent: 0pt, shaped.join()) }

  // Drop cap: size the initial so its cap height spans `lines` lines, set
  // the words that fit beside it in a narrower column, then the rest.
  let lead-gap = pm-leading.get().to-absolute()
  let cap-h = measure(text(top-edge: "cap-height", bottom-edge: "baseline", "H")).height
  let needed = cap-h + (lines - 1) * (cap-h + lead-gap)
  let size = text.size * (needed / cap-h)
  let cap = text(size: size, top-edge: "cap-height", bottom-edge: "baseline", initial)
  // Width comes from a state rather than layout(): wrapping the result in a
  // layout block would stop the next paragraph from being indented.
  let gap = 0.12em.to-absolute()
  let cap-w = measure(cap).width
  let w = pm-measure.get() - cap-w - gap
  let fits(k) = measure(block(width: w, par(first-line-indent: 0pt, shaped.slice(0, k).join()))).height <= needed + 1pt
  // Largest k whose words fit in `lines` lines beside the initial.
  let (lo, hi) = (1, shaped.len())
  while lo < hi {
    let mid = calc.quo(lo + hi + 1, 2)
    if fits(mid) { lo = mid } else { hi = mid - 1 }
  }
  let k = lo
  while k > 1 and type(shaped.at(k - 1)) != str and shaped.at(k - 1).func() == [ ].func() { k -= 1 }
  let beside = shaped.slice(0, k).join()
  let more = k < shaped.len()
  block(below: lead-gap, grid(columns: (cap-w, w), column-gutter: gap,
    cap,
    par(first-line-indent: 0pt, if more { beside + linebreak(justify: true) } else { beside })))
  if more { par(first-line-indent: 0pt, shaped.slice(k).join()) }
}

// ---------------------------------------------------------------- pages

#let _chapter-label(d, lang) = {
  let chapter = get(d, "chapter")
  if chapter == none { return none }
  let word = get(d, "chapter-label", default: if lang == "id" { "Bab" } else { "Chapter" })
  let num = if type(chapter) == int {
    numbering(if get(d, "numbering", default: "roman") == "roman" { "I" } else { "1" }, chapter)
  } else { str(chapter) }
  word + " " + num
}

/// Page, text and block settings. `s` holds the settings; `book-title` is the
/// left-hand running head.
#let _setup(s, book-title, body) = {
  let lang = get(s, "lang", default: "en")
  let (pw, ph, margin) = _sizes.at(str(get(s, "size", default: "13x19")), default: _sizes.at("13x19"))
  let font = get(s, "font", default: "EB Garamond")
  let size = if filled(get(s, "font-size")) { eval(str(get(s, "font-size"))) } else { 11pt }
  let leading = if filled(get(s, "leading")) { eval(str(get(s, "leading"))) } else { 0.72em }
  let indent = if filled(get(s, "indent")) { eval(str(get(s, "indent"))) } else { 1.1em }
  let running = get(s, "running-head", default: true)

  set text(font: font-stack(font, fonts.serif), size: size, lang: lang, fill: colors.ink, hyphenate: true, number-type: "old-style")
  set par(justify: get(s, "justify", default: true), leading: leading, spacing: leading, first-line-indent: indent)
  set block(spacing: leading)
  pm-lang.update(lang)
  pm-accent.update(colors.ink)
  pm-opener.update(get(s, "opener", default: "dropcap"))
  pm-leading.update(leading)
  pm-measure.update(pw - margin.inside - margin.outside)

  // Page kinds: front matter (no folios), chapter opening (folio at the
  // foot), blank page before a chapter (nothing), text page (running head).
  let on-page(lbl) = query(lbl).filter(m => m.location().page() == here().page())
  let kind() = {
    let p = here().page()
    if query(<pm-front>).any(m => m.location().page() >= p) { return "front" }
    if on-page(<pm-chapter>).len() > 0 { return "opening" }
    let ends = query(<pm-end>).filter(m => m.location().page() < p)
    let opens = query(<pm-chapter>).filter(m => m.location().page() > p)
    if ends.len() > 0 and opens.len() > 0 {
      let last-end = ends.last().location().page()
      let next-open = opens.first().location().page()
      let earlier-open = query(<pm-chapter>).filter(m => m.location().page() > last-end and m.location().page() < p)
      if earlier-open.len() == 0 and next-open > p { return "blank" }
    }
    "text"
  }
  let current-title() = {
    let before = query(selector(<pm-chapter>).before(here()))
    if before.len() > 0 { before.last().value } else { none }
  }

  set page(
    width: pw, height: ph, margin: margin, binding: left,
    header-ascent: 45%, footer-descent: 35%,
    header: context {
      if not running or kind() != "text" { return }
      let n = counter(page).display()
      set text(size: 0.82em, number-type: "lining")
      if calc.even(here().page()) {
        grid(columns: (auto, 1fr), column-gutter: 1.2em, n, if book-title != none { smallcaps(md(book-title)) })
      } else {
        grid(columns: (1fr, auto), column-gutter: 1.2em, align(right, emph(md(current-title()))), n)
      }
    },
    footer: context {
      let k = kind()
      if k in ("front", "blank") or (running and k == "text") { return }
      set text(size: 0.82em, number-type: "lining")
      align(center, counter(page).display())
    },
  )

  // ---- body typography
  show heading: set text(weight: "regular")
  show heading: set par(first-line-indent: 0pt)
  show heading.where(level: 1): it => block(above: 1.8em, below: 1em, sticky: true, width: 100%,
    align(center, text(size: 1.15em, style: "italic", it.body)))
  show heading.where(level: 2): it => block(above: 1.7em, below: 0.9em, sticky: true, width: 100%, {
    set par(justify: false, first-line-indent: 0pt)
    align(center, text(size: 1em, tracking: 0.04em, smallcaps(all: false, it.body)))
  })
  show heading.where(level: 3): it => block(above: 1.3em, below: 0.6em, sticky: true, {
    set par(justify: false, first-line-indent: 0pt)
    text(style: "italic", it.body)
  })
  show quote.where(block: true): it => block(above: 1em, below: 1em, inset: (x: 1.2em), {
    set par(first-line-indent: 0pt, spacing: 0.6em)
    set text(size: 0.93em)
    it.body
  })
  // Lines touch (ascender to descender, no leading) so box-drawing
  // diagrams in code blocks join up.
  show raw.where(block: true): it => block(above: 1em, below: 1em, inset: (left: 1.2em), {
    set par(leading: 0em, justify: false)
    set text(font: fonts.mono, size: 0.78em, top-edge: "ascender", bottom-edge: "descender")
    it
  })
  show raw.where(block: false): set text(font: fonts.mono, size: 0.85em)
  set list(indent: 0.6em, body-indent: 0.5em, spacing: leading)
  set enum(indent: 0.6em, body-indent: 0.5em, spacing: leading)
  show list: set par(first-line-indent: 0pt)
  show enum: set par(first-line-indent: 0pt)
  show figure: set par(first-line-indent: 0pt)
  set figure.caption(separator: ". ")
  show figure.caption: set text(size: 0.88em)
  show figure.where(kind: table): set figure(supplement: t(lang, "table"))
  show figure.where(kind: image): set figure(supplement: t(lang, "figure"))
  show: markdown-tables
  show table: set text(size: 0.85em, number-type: "lining")
  set footnote.entry(separator: line(length: 25%, stroke: 0.4pt), gap: 0.4em)
  show footnote.entry: set text(size: 0.8em)
  show footnote.entry: set par(first-line-indent: 0pt)

  body
}

/// Chapter opening: label, title, attribution. Marks the page for running
/// heads and adds an (invisible) heading for the contents and PDF bookmarks.
#let _opening(d, lang) = {
  let label = _chapter-label(d, lang)
  let title = get(d, "title")
  [#metadata(plain(title)) <pm-chapter>]
  place(hide(heading(level: 1, outlined: true, bookmarked: true, numbering: none,
    supplement: if label != none { [#label] } else { [] }, md(title))))
  set par(justify: false, first-line-indent: 0pt)
  v(18%)
  align(center, {
    if label != none {
      text(size: 1.05em, tracking: 0.12em, smallcaps(all: false, label))
      v(0.9em)
    }
    text(size: 1.75em, style: "italic", hyphenate: false, md(title))
    if filled(get(d, "subtitle")) {
      v(0.4em)
      text(size: 1.1em, md(get(d, "subtitle")))
    }
    if filled(get(d, "attribution")) {
      v(1.4em)
      text(size: 0.88em, style: "italic", md(get(d, "attribution")))
    }
  })
  v(2.4em)
}

// ---------------------------------------------------------------- single chapter

#let template(data: (:), brand: (:), base: "", body) = {
  let d = data
  check-keys(d, _fields, "the front matter")
  require(d, "title", "the front matter")
  let lang = get(d, "lang", default: "en")
  let book = get(d, "book")
  set document(title: plain(if book != none { book + " — " } else { "" }) + plain(get(d, "title")), author: plain(get(d, "author")))
  show: _setup.with(d, book)
  if filled(get(d, "first-page")) { counter(page).update(int(get(d, "first-page"))) }
  _opening(d, lang)
  body
}

// ---------------------------------------------------------------- whole book

/// One chapter inside a book project. `data` is the chapter's front matter;
/// book-level settings come from the project and are not repeated here.
#let chapter(data: (:), lang: "en", first: false, body) = {
  check-keys(data, _fields, "the front matter of chapter \"" + plain(get(data, "title", default: "?")) + "\"")
  require(data, "title", "a chapter's front matter")
  pagebreak(to: "odd", weak: true)
  if first { counter(page).update(1) }
  _opening(data, lang)
  body
  [#metadata(none) <pm-end>]
}

#let _title-page(d) = {
  set par(justify: false, first-line-indent: 0pt)
  v(22%)
  align(center, {
    text(size: 2.1em, style: "italic", hyphenate: false, md(get(d, "title")))
    if filled(get(d, "subtitle")) { v(0.6em); text(size: 1.15em, md(get(d, "subtitle"))) }
    v(2.2em)
    line(length: 18%, stroke: 0.5pt)
    v(2.2em)
    if filled(get(d, "author")) { text(size: 1.1em, tracking: 0.08em, smallcaps(all: false, md(get(d, "author")))) }
  })
  v(1fr)
  let foot = (get(d, "publisher"), get(d, "year")).filter(filled).map(x => md(str(x)))
  if foot.len() > 0 { align(center, text(size: 0.85em, foot.join(" · "))) }
}

#let _contents(d, lang) = {
  set par(justify: false, first-line-indent: 0pt)
  v(10%)
  align(center, text(size: 1.05em, tracking: 0.12em, smallcaps(all: false,
    get(d, "toc-title", default: t(lang, "contents")))))
  v(2.2em)
  show outline.entry.where(level: 1): it => {
    let h = it.element
    block(above: 1.1em, link(h.location(), grid(columns: (1fr, auto), column-gutter: 1em, align: (left, right + bottom),
      {
        if h.supplement != [] { text(size: 0.85em, tracking: 0.08em, smallcaps(all: false, h.supplement)); linebreak() }
        emph(h.body)
      },
      text(number-type: "lining", it.page()),
    )))
  }
  outline(title: none, depth: 1)
}

/// A whole book from book.yaml: title page, contents, then every chapter
/// (main.typ calls `chapter` once per file).
#let book(data: (:), brand: (:), base: "", body) = {
  let d = data
  check-keys(d, _book-fields, "book.yaml")
  require(d, "title", "book.yaml")
  let lang = get(d, "lang", default: "en")
  set document(title: plain(get(d, "title")), author: plain(get(d, "author")))
  show: _setup.with(d, get(d, "title"))
  _title-page(d)
  pagebreak(to: "odd")
  if get(d, "toc", default: true) != false { _contents(d, lang) }
  [#metadata(none) <pm-front>]
  body
}

/// EPUB cover: one page rendered to PNG by the CLI.
#let cover(data: (:)) = {
  let d = data
  set page(width: 100mm, height: 160mm, margin: (x: 12mm, y: 16mm), fill: rgb("#f4efe6"))
  set text(font: font-stack("EB Garamond", fonts.serif), fill: rgb("#1f2933"), lang: get(d, "lang", default: "en"))
  set par(justify: false)
  place(top + center, dy: 4mm, line(length: 40%, stroke: 0.6pt + rgb("#8a6d3b")))
  v(30%)
  align(center, {
    text(size: 25pt, style: "italic", hyphenate: false, md(get(d, "title")))
    if filled(get(d, "subtitle")) { v(5mm); text(size: 12pt, md(get(d, "subtitle"))) }
  })
  v(1fr)
  align(center, text(size: 12pt, tracking: 0.12em, smallcaps(all: false, md(get(d, "author", default: "")))))
  v(6mm)
  align(center, line(length: 40%, stroke: 0.6pt + rgb("#8a6d3b")))
}
