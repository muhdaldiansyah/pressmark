// pressmark — template "cv"
// CVs and résumés from one YAML file. See templates/cv/README.md.
//
//   layout: single   one column, reading order = visual order. Safe for
//                    applicant tracking systems (ATS). The default.
//   layout: sidebar  contact and short sections (side: true) in a tinted
//                    left column. Looks more designed; less ATS-friendly.

#import "../_shared/core.typ": *
#import "../_shared/components.typ": *

#let _fields = (
  "template", "brand", "output", "lang", "layout",
  "name", "headline", "photo", "contact", "summary", "summary-title", "sections",
  "accent", "font", "font-size", "paper", "footer",
)
#let _section-fields = ("title", "side", "entries", "groups", "items", "text", "inline")
#let _entry-fields = ("title", "org", "location", "date", "start", "end", "url", "text", "bullets")
#let _contact-fields = ("location", "phone", "email", "website", "linkedin", "github", "links")

// ---------------------------------------------------------------- contact

#let _url(s) = if str(s).starts-with("http") { str(s) } else { "https://" + str(s) }
#let _bare(s) = str(s).replace(regex("^https?://(www\.)?"), "").trim("/")

/// Contact entries as (label, content) pairs, in a fixed, scannable order.
#let _contact-labels = (
  en: (location: "Location", phone: "Phone", email: "Email", website: "Website", linkedin: "LinkedIn", github: "GitHub", link: "Link"),
  id: (location: "Lokasi", phone: "Telepon", email: "Email", website: "Situs web", linkedin: "LinkedIn", github: "GitHub", link: "Tautan"),
)

#let _contacts(c, lang) = {
  if c == none { return () }
  check-keys(c, _contact-fields, "contact")
  let l = _contact-labels.at(lang, default: _contact-labels.en)
  let out = ()
  if filled(get(c, "location")) { out.push((l.location, md(get(c, "location")))) }
  if filled(get(c, "phone")) { out.push((l.phone, link("tel:" + str(get(c, "phone")).replace(" ", ""), str(get(c, "phone"))))) }
  if filled(get(c, "email")) { out.push((l.email, link("mailto:" + str(get(c, "email")), str(get(c, "email"))))) }
  for key in ("website", "linkedin", "github") {
    let v = get(c, key)
    if filled(v) { out.push((l.at(key), link(_url(v), _bare(v)))) }
  }
  for x in as-list(get(c, "links")) {
    let url = get(x, "url", default: x)
    out.push((get(x, "label", default: l.link), link(_url(url), md(get(x, "text", default: _bare(url))))))
  }
  out
}

// ---------------------------------------------------------------- sections

#let _date(e, lang) = {
  if filled(get(e, "date")) { return md(get(e, "date")) }
  let s = get(e, "start")
  let en = get(e, "end")
  if not filled(s) and not filled(en) { return none }
  let fmt(v) = if v == none { none } else if lower(str(v)) in ("present", "now", "sekarang") { t(lang, "present") } else { fmt-date(v, lang, short: true) }
  let parts = (fmt(s), fmt(en)).filter(filled)
  parts.join([ – ])
}

#let _heading(title, accent) = block(above: 1.7em, below: 0.85em, sticky: true, {
  // No letter-spacing: tracked capitals extract as "EX PERIENCE", which
  // applicant tracking systems fail to recognise as a section heading.
  text(size: 0.92em, weight: "bold", fill: accent, upper(md(title)))
  v(-0.55em)
  line(length: 100%, stroke: 0.5pt + colors.rule)
})

#let _entry(e, lang, accent) = {
  check-keys(e, _entry-fields, "a cv entry")
  let date = _date(e, lang)
  let title = md(get(e, "title"))
  if filled(get(e, "url")) { title = link(_url(get(e, "url")), title) }
  let sub = (get(e, "org"), get(e, "location")).filter(filled).map(md)
  block(above: 1.25em, below: 0.6em, breakable: true, {
    block(sticky: true, below: 0.55em, {
      grid(columns: (1fr, auto), column-gutter: 1em,
        text(weight: "semibold", title),
        text(size: 0.92em, fill: colors.muted, number-width: "tabular", date))
      if sub.len() > 0 {
        v(0.3em, weak: true)
        text(fill: colors.muted, sub.join([ · ]))
      }
    })
    if filled(get(e, "text")) { block(above: 0.45em, md(get(e, "text"))) }
    let bullets = as-list(get(e, "bullets"))
    if bullets.len() > 0 {
      set list(indent: 0.1em, body-indent: 0.55em, spacing: 0.6em, marker: text(fill: accent, "•"))
      list(..bullets.map(md))
    }
  })
}

#let _section(s, lang, accent, compact: false) = {
  check-keys(s, _section-fields, "the section \"" + str(get(s, "title", default: "?")) + "\"")
  _heading(get(s, "title", default: ""), accent)
  if filled(get(s, "text")) { md(get(s, "text")) }
  for e in as-list(get(s, "entries")) { _entry(e, lang, accent) }
  let groups = as-list(get(s, "groups"))
  if groups.len() > 0 {
    set par(justify: false)
    if compact {
      for g in groups {
        block(above: 0.7em, below: 0.7em, {
          text(weight: "semibold", md(get(g, "label")))
          linebreak()
          text(fill: colors.ink, as-list(get(g, "items")).map(md).join(", "))
        })
      }
    } else {
      grid(columns: (auto, 1fr), column-gutter: 1.1em, row-gutter: 0.65em,
        ..groups.map(g => (
          text(weight: "semibold", md(get(g, "label"))),
          as-list(get(g, "items")).map(md).join(", "),
        )).flatten())
    }
  }
  let items = as-list(get(s, "items"))
  if items.len() > 0 {
    if get(s, "inline", default: false) == true {
      items.map(md).join(h(0.4em) + text(fill: colors.faint, sym.dot.c) + h(0.4em))
    } else {
      set list(indent: 0.1em, body-indent: 0.55em, spacing: 0.55em, marker: text(fill: accent, "•"))
      list(..items.map(md))
    }
  }
}

#let _photo(path, size) = box(clip: true, radius: 50%, width: size, height: size,
  image(path, width: size, height: size, fit: "cover"))

// ---------------------------------------------------------------- template

#let template(data: (:), brand: (:), base: "", body) = {
  let d = data
  check-keys(d, _fields, "the CV")
  require(d, "name", "the CV")

  let lang = get(d, "lang", default: "en")
  let b = brand-info(brand)
  let accent = if filled(get(d, "accent")) { rgb(get(d, "accent")) } else { b.accent }
  let font = get(d, "font", default: b.font)
  let layout = get(d, "layout", default: "single")
  let size = if filled(get(d, "font-size")) { eval(str(get(d, "font-size"))) } else if layout == "sidebar" { 9.5pt } else { 10pt }
  let contacts = _contacts(get(d, "contact"), lang)
  let sections = as-list(get(d, "sections"))
  if filled(get(d, "summary")) {
    sections.insert(0, (title: get(d, "summary-title", default: if lang == "id" { "Ringkasan" } else { "Profile" }), text: get(d, "summary")))
  }
  let photo = if filled(get(d, "photo")) { resolve(base, get(d, "photo")) }
  let name = get(d, "name")
  let running = context {
    if counter(page).get().first() > 1 {
      set text(size: 8pt, fill: colors.muted)
      align(right)[#md(get(d, "footer", default: name)) · #t(lang, "page") #counter(page).display()]
    }
  }

  set document(title: plain(name) + " — CV", author: plain(name))
  set text(font: font-stack(font, fonts.sans), size: size, lang: lang, fill: colors.ink)
  set par(justify: false, leading: 0.66em, spacing: 0.9em)
  show link: it => it
  pm-lang.update(lang)
  pm-accent.update(accent)

  if layout == "sidebar" {
    let side-w = 64mm
    set page(
      paper: get(d, "paper", default: "a4"),
      margin: (left: 0mm, right: 15mm, top: 15mm, bottom: 15mm),
      background: place(left + top, rect(width: side-w, height: 100%, fill: colors.fill)),
      header: running,
    )
    let side = sections.filter(s => get(s, "side", default: false) == true)
    let main = sections.filter(s => get(s, "side", default: false) != true)
    grid(
      columns: (side-w, 1fr),
      column-gutter: 9mm,
      // sidebar
      block(inset: (left: 11mm, right: 6mm), width: 100%, {
        if photo != none { align(center, _photo(photo, 34mm)); v(5mm) }
        _heading(t(lang, "contact"), accent)
        set par(spacing: 0.5em)
        for (label, value) in contacts {
          block(below: 0.75em, {
            text(size: 0.82em, fill: colors.muted, label)
            linebreak()
            value
          })
        }
        for s in side { _section(s, lang, accent, compact: true) }
      }),
      // main column
      {
        text(size: 2.3em, weight: "semibold", md(name))
        if filled(get(d, "headline")) {
          v(0.35em, weak: true)
          text(size: 1.15em, fill: accent, md(get(d, "headline")))
        }
        v(2mm)
        for s in main { _section(s, lang, accent) }
      },
    )
  } else {
    set page(
      paper: get(d, "paper", default: "a4"),
      margin: (x: 18mm, top: 16mm, bottom: 16mm),
      header: running,
    )
    grid(
      columns: if photo != none { (1fr, auto) } else { (1fr,) },
      column-gutter: 8mm,
      align: (left + horizon, right + horizon),
      {
        text(size: 2.4em, weight: "semibold", md(name))
        if filled(get(d, "headline")) {
          v(0.35em, weak: true)
          text(size: 1.15em, fill: accent, md(get(d, "headline")))
        }
        if contacts.len() > 0 {
          v(0.75em, weak: true)
          text(size: 0.92em, fill: colors.muted,
            contacts.map(((_, v)) => box(v)).join(h(0.45em) + text(fill: colors.faint, sym.dot.c) + h(0.45em)))
        }
      },
      if photo != none { _photo(photo, 28mm) },
    )
    v(1mm)
    for s in sections { _section(s, lang, accent) }
  }
}
