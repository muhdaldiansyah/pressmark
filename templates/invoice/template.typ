// pressmark — template "invoice"
// Invoices, quotations, receipts and purchase orders from one YAML file.
// All amounts are computed here with exact decimals; nothing is typed by hand.
// See templates/invoice/README.md for the data format.

#import "../_shared/core.typ": *
#import "../_shared/money.typ": *
#import "../_shared/components.typ": *

#let _fields = (
  "template", "brand", "output", "lang", "type", "number", "date", "due",
  "valid-until", "reference", "currency", "decimals", "seller", "client",
  "ship-to", "subject", "intro", "items", "discount", "taxes", "tax", "fees",
  "paid", "status", "payment", "notes", "terms", "signer", "signature",
  "place", "in-words", "stamp-duty", "amount", "for", "accent", "font",
  "font-size", "paper",
)
#let _item-fields = ("description", "detail", "qty", "unit", "price", "discount")
#let _party-fields = ("name", "attention", "address", "tax-id", "email", "phone")
#let _types = ("invoice", "quotation", "receipt", "purchase-order")

// ---------------------------------------------------------------- math

#let _sum(xs) = xs.fold(decimal("0"), (a, b) => a + b)
#let _pct(x) = dec(x) / decimal("100")

/// Ratio like "11/12" or 0.9 to a decimal.
#let _ratio(x) = {
  if x == none { return decimal("1") }
  let s = str(x)
  if s.contains("/") {
    let (a, b) = s.split("/")
    dec(a) / dec(b)
  } else { dec(x) }
}

#let compute(d) = {
  let currency = get(d, "currency", default: "IDR")
  let digits = get(d, "decimals", default: currency-digits(currency))
  let r(x) = round-money(x, digits)

  let lines = as-list(get(d, "items")).enumerate().map(((i, it)) => {
    check-keys(it, _item-fields, "item " + str(i + 1))
    require(it, "description", "item " + str(i + 1))
    let qty = dec(get(it, "qty", default: 1))
    let price = dec(get(it, "price", default: 0))
    let gross = qty * price
    let disc = get(it, "discount")
    let off = if disc == none { decimal("0") } else if is-percent(disc) { gross * _pct(disc) } else { dec(disc) }
    (item: it, qty: qty, price: price, discount: disc, amount: r(gross - off))
  })
  let subtotal = _sum(lines.map(l => l.amount))
  let disc = get(d, "discount")
  let discount = if disc == none { decimal("0") } else if is-percent(disc) { r(subtotal * _pct(disc)) } else { r(dec(disc)) }
  let base = subtotal - discount

  let tax-list = if filled(get(d, "taxes")) { as-list(get(d, "taxes")) } else if filled(get(d, "tax")) { (get(d, "tax"),) } else { () }
  let taxes = tax-list.map(tx => {
    let rate = get(tx, "rate", default: 0)
    let on = base * _ratio(get(tx, "base"))
    (name: get(tx, "name", default: "Tax"), rate: rate, base: get(tx, "base"), amount: r(on * _pct(rate)))
  })
  let fees = as-list(get(d, "fees")).map(f => (label: get(f, "label", default: ""), amount: r(dec(get(f, "amount", default: 0)))))

  let total = if lines.len() == 0 and get(d, "amount") != none {
    r(dec(get(d, "amount")))
  } else {
    base + _sum(taxes.map(x => x.amount)) + _sum(fees.map(x => x.amount))
  }
  let paid = if get(d, "paid") != none { r(dec(get(d, "paid"))) } else { none }
  (
    currency: currency, digits: digits, lines: lines, subtotal: subtotal,
    discount: discount, discount-raw: disc, base: base, taxes: taxes, fees: fees,
    total: total, paid: paid, balance: if paid != none { total - paid } else { none },
  )
}

// ---------------------------------------------------------------- pieces

#let _qty(q, lang) = {
  let s = str(calc.round(q, digits: 3))
  if s.contains(".") { s = s.trim("0", at: end).trim(".", at: end) }
  if lang == "id" { s.replace(".", ",") } else { s }
}

#let _party(label, p, lang) = {
  if not filled(p) { return none }
  if type(p) == dictionary { check-keys(p, _party-fields, label) }
  block(breakable: false, {
    set par(spacing: 0.45em, leading: 0.55em)
    text(size: 0.78em, weight: "semibold", fill: colors.muted, tracking: 0.08em, upper(label))
    v(0.35em)
    if type(p) != dictionary { lines(p) } else {
      text(weight: "semibold", md(get(p, "name")))
      if filled(get(p, "attention")) { linebreak(); md(get(p, "attention")) }
      if filled(get(p, "address")) { linebreak(); text(fill: colors.muted, lines(get(p, "address"))) }
      let extra = ()
      if filled(get(p, "email")) { extra.push(str(get(p, "email"))) }
      if filled(get(p, "phone")) { extra.push(str(get(p, "phone"))) }
      if extra.len() > 0 { linebreak(); text(fill: colors.muted, extra.join(" · ")) }
      if filled(get(p, "tax-id")) { linebreak(); text(fill: colors.muted)[#t(lang, "tax-id"): #get(p, "tax-id")] }
    }
  })
}

#let _status-color(s) = (paid: colors.good, overdue: colors.bad, void: colors.bad, draft: colors.faint).at(s, default: colors.muted)

#let _stamp-duty-box(lang) = box(
  width: 24mm, height: 17mm, stroke: (paint: colors.faint, thickness: 0.6pt, dash: "dashed"), radius: 2pt,
  align(center + horizon, text(size: 7pt, fill: colors.faint)[#t(lang, "stamp-duty") \ Rp10.000]))

#let _sign-block(signer, base, lang, city, date, heading, duty) = {
  if signer == none { return none }
  block(breakable: false, width: 62mm, {
    set par(spacing: 0.45em, leading: 0.55em)
    if filled(city) { [#md(city), #date] } else { date }
    if heading != none { linebreak(); heading }
    v(0.4em)
    box(height: 20mm, width: 100%, {
      if duty { place(left + horizon, dx: 22mm, _stamp-duty-box(lang)) }
      let sig = get(signer, "signature")
      if filled(sig) { place(left + horizon, image(resolve(base, sig), height: 17mm)) }
    })
    v(0.2em)
    text(weight: "semibold", md(get(signer, "name", default: "")))
    if filled(get(signer, "title")) { linebreak(); text(fill: colors.muted, md(get(signer, "title"))) }
  })
}

// ---------------------------------------------------------------- template

#let template(data: (:), brand: (:), base: "", body) = {
  let d = data
  check-keys(d, _fields, "the invoice")
  require(d, "number", "the invoice")
  let kind = get(d, "type", default: "invoice")
  if kind not in _types { panic("pressmark: `type` must be one of " + _types.join(", ") + ", not `" + str(kind) + "`.") }

  let lang = get(d, "lang", default: "en")
  let b = brand-info(brand, override: get(d, "seller"))
  if not filled(b.name) {
    panic("pressmark: the invoice has no seller. Create a brand.yaml next to it (pressmark new brand) or add a `seller:` block with at least `name`.")
  }
  let accent = if filled(get(d, "accent")) { rgb(get(d, "accent")) } else { b.accent }
  let font = get(d, "font", default: b.font)
  let size = if filled(get(d, "font-size")) { eval(str(get(d, "font-size"))) } else { 9.5pt }
  let c = compute(d)
  let money(x) = fmt-money(x, c.currency, lang, digits: c.digits)
  let date = fmt-date(get(d, "date", default: "today"), lang)
  let status = lower(str(get(d, "status", default: "")))
  let title = t(lang, kind)
  let receipt-only = kind == "receipt" and c.lines.len() == 0
  let signer = if get(d, "signature") == false { none } else if filled(get(d, "signer")) { get(d, "signer") } else { b.signer }
  let signer-base = if filled(get(d, "signer")) { base } else { b.base }
  let duty-default = kind == "receipt" and c.currency == "IDR" and c.total > decimal("5000000")
  let duty = get(d, "stamp-duty", default: duty-default) == true
  let words = get(d, "in-words", default: lang == "id" or kind == "receipt")

  set document(title: title + " " + plain(get(d, "number")), author: plain(b.name))
  set text(font: font-stack(font, fonts.sans), size: size, lang: lang, fill: colors.ink, number-width: "tabular")
  set par(justify: false, leading: 0.62em, spacing: 0.9em)
  pm-lang.update(lang)
  pm-accent.update(accent)

  set page(
    paper: get(d, "paper", default: "a4"),
    margin: (x: 18mm, top: 16mm, bottom: 20mm),
    footer: context {
      set text(size: 7.5pt, fill: colors.muted)
      let n = counter(page).final().first()
      grid(columns: (1fr, auto),
        [#title #get(d, "number")#if filled(b.website) [ · #b.website]],
        if n > 1 [#t(lang, "page") #counter(page).display() #t(lang, "of") #n])
    },
    background: if status == "draft" { watermark(t(lang, "stamp-draft")) },
  )

  // ---- header: seller left, title + meta right
  let meta = ((t(lang, "number"), str(get(d, "number"))), (t(lang, "issued"), date))
  if kind == "invoice" and filled(get(d, "due")) { meta.push((t(lang, "due"), fmt-date(get(d, "due"), lang))) }
  if kind == "quotation" and filled(get(d, "valid-until")) { meta.push((t(lang, "valid-until"), fmt-date(get(d, "valid-until"), lang))) }
  if filled(get(d, "reference")) { meta.push((t(lang, "reference"), md(get(d, "reference")))) }

  grid(
    columns: (1fr, auto),
    column-gutter: 10mm,
    {
      set par(spacing: 0.4em, leading: 0.5em)
      if filled(b.logo) {
        image(b.logo, height: 11mm)
        v(4mm)
        text(weight: "semibold", md(b.name))
      } else {
        text(size: 14pt, weight: "semibold", md(b.name))
        v(1mm)
      }
      set text(size: 0.9em, fill: colors.muted)
      if filled(b.address) { linebreak(); lines(b.address) }
      let ci = contact-items(b)
      if ci.len() > 0 { linebreak(); ci.join(" · ") }
      if filled(b.tax-id) { linebreak(); [#t(lang, "tax-id"): #b.tax-id] }
    },
    align(right, {
      text(size: 22pt, weight: "semibold", fill: accent, title)
      v(3mm)
      grid(columns: (auto, auto), column-gutter: 5mm, row-gutter: 0.5em, align: (right, right),
        ..meta.map(((k, v)) => (text(fill: colors.muted, k), text(weight: "medium", v))).flatten())
      if status in ("paid", "overdue", "void") {
        v(4mm)
        stamp(t(lang, "stamp-" + status), _status-color(status))
      }
    }),
  )
  v(7mm)
  line(length: 100%, stroke: 0.5pt + colors.rule)
  v(5mm)

  // ---- receipt without items: classic "kuitansi"
  if receipt-only {
    let row(label, value) = (text(fill: colors.muted, label), value)
    grid(columns: (38mm, 1fr), row-gutter: 1.1em, column-gutter: 4mm,
      ..row(t(lang, "received-from"), text(weight: "semibold", md(get(get(d, "client", default: (:)), "name", default: get(d, "client"))))),
      ..row(t(lang, "sum-of"), block(fill: colors.fill, inset: (x: 8pt, y: 6pt), width: 100%, radius: 2pt,
        text(style: "italic", in-words(c.total, c.currency, lang, digits: c.digits)))),
      ..row(t(lang, "for-payment-of"), md(get(d, "for", default: get(d, "subject", default: "")))),
    )
    v(10mm)
    grid(columns: (1fr, auto), align: (left + bottom, left),
      box(stroke: (y: 1.2pt + colors.ink), inset: (x: 4pt, y: 8pt),
        text(size: 18pt, weight: "bold", money(c.total))),
      _sign-block(signer, signer-base, lang, get(d, "place"), date, none, duty))
    if filled(get(d, "notes")) { v(8mm); text(size: 0.9em, fill: colors.muted, md(get(d, "notes"))) }
    return
  }

  // ---- parties
  let left-label = (invoice: "bill-to", quotation: "prepared-for", receipt: "received-from", purchase-order: "vendor").at(kind)
  grid(columns: (1fr, 1fr), column-gutter: 10mm,
    _party(t(lang, left-label), get(d, "client"), lang),
    _party(t(lang, "ship-to"), get(d, "ship-to"), lang))
  if filled(get(d, "subject")) {
    v(5mm)
    text(weight: "semibold", md(get(d, "subject")))
  }
  if filled(get(d, "intro")) {
    v(2mm)
    md(get(d, "intro"))
  }
  v(5mm)

  // ---- items
  let has-unit = c.lines.any(l => filled(get(l.item, "unit")))
  let heads = ([\#], t(lang, "description"), t(lang, "qty"))
  if has-unit { heads.push(t(lang, "unit")) }
  heads += (t(lang, "price"), t(lang, "amount"))
  let cols = (auto, 1fr, auto) + (if has-unit { (auto,) } else { () }) + (auto, auto)
  let aligns = (right, left, right) + (if has-unit { (left,) } else { () }) + (right, right)
  let rows = c.lines.enumerate().map(((i, l)) => {
    let desc = {
      md(get(l.item, "description"))
      if filled(get(l.item, "detail")) { linebreak(); text(size: 0.9em, fill: colors.muted, md(get(l.item, "detail"))) }
      if l.discount != none {
        linebreak()
        text(size: 0.9em, fill: colors.muted)[#t(lang, "discount") #if is-percent(l.discount) { str(l.discount) } else { money(dec(l.discount)) }]
      }
    }
    let r = (text(fill: colors.muted, str(i + 1)), desc, _qty(l.qty, lang))
    if has-unit { r.push(md(get(l.item, "unit", default: ""))) }
    r + (money(l.price), money(l.amount))
  })
  table(
    columns: cols,
    align: (x, y) => aligns.at(x) + top,
    inset: (x: 6pt, y: 6.5pt),
    stroke: (x, y) => (
      top: if y == 0 { 0.9pt + colors.ink } else if y == 1 { 0.6pt + colors.ink } else { 0.4pt + colors.rule },
      bottom: if y == rows.len() { 0.9pt + colors.ink },
    ),
    fill: (x, y) => if y == 0 { colors.fill },
    table.header(..heads.map(h => text(size: 0.88em, weight: "semibold", h))),
    ..rows.flatten(),
  )

  // ---- totals (right) and amount in words + notes (left)
  let total-rows = ((t(lang, "subtotal"), money(c.subtotal), false),)
  if c.discount != decimal("0") {
    let label = t(lang, "discount") + if is-percent(c.discount-raw) { " " + str(c.discount-raw) } else { "" }
    total-rows.push((label, money(-c.discount), false))
  }
  for tx in c.taxes {
    let label = str(tx.name) + " " + str(tx.rate).trim("%") + "%"
    if tx.base != none { label += " × " + str(tx.base) }
    total-rows.push((label, money(tx.amount), false))
  }
  for f in c.fees { total-rows.push((f.label, money(f.amount), false)) }
  let totals = block(width: 100%, breakable: false, {
    grid(columns: (1fr, auto), row-gutter: 0.75em, column-gutter: 6mm, align: (left, right),
      ..total-rows.map(((k, v, _)) => (text(fill: colors.muted, k), v)).flatten())
    v(0.6em)
    line(length: 100%, stroke: 1pt + colors.ink)
    v(0.2em)
    grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
      text(weight: "semibold", t(lang, "total")),
      text(size: 1.35em, weight: "bold", money(c.total)))
    if c.paid != none {
      v(0.5em)
      grid(columns: (1fr, auto), row-gutter: 0.75em, align: (left, right),
        text(fill: colors.muted, t(lang, "paid")), money(-c.paid))
      v(0.5em)
      block(fill: accent.lighten(90%), inset: (x: 6pt, y: 6pt), radius: 2pt, width: 100%,
        grid(columns: (1fr, auto), align: (left + horizon, right + horizon),
          text(weight: "semibold", fill: accent, t(lang, "balance")),
          text(size: 1.15em, weight: "bold", fill: accent, money(c.balance))))
    }
  })
  let amount-for-words = if c.balance != none and c.balance > decimal("0") and kind == "invoice" { c.balance } else { c.total }
  let left-col = {
    if words {
      text(size: 0.78em, weight: "semibold", fill: colors.muted, tracking: 0.08em, upper(t(lang, "in-words")))
      v(0.3em)
      block(fill: colors.fill, inset: (x: 8pt, y: 7pt), radius: 2pt, width: 100%,
        text(style: "italic", in-words(amount-for-words, c.currency, lang, digits: c.digits)))
    }
    if filled(get(d, "notes")) {
      v(4mm)
      text(size: 0.78em, weight: "semibold", fill: colors.muted, tracking: 0.08em, upper(t(lang, "notes")))
      v(0.3em)
      md(get(d, "notes"))
    }
  }
  v(5mm)
  grid(columns: (1fr, 78mm), column-gutter: 12mm, left-col, totals)

  // ---- payment details and signature
  let pay = get(d, "payment")
  // Bank accounts: from `payment`, otherwise from brand.yaml (invoices only;
  // a quotation shows accounts only when asked to).
  let banks = if type(pay) == dictionary and filled(get(pay, "bank")) { as-list(get(pay, "bank")) }
    else if type(pay) == array { pay }
    else if kind == "invoice" { b.bank }
    else { () }
  let pay-note = if type(pay) == str { pay } else { get(pay, "note") }
  let show-pay = kind in ("invoice", "quotation") and (banks.len() > 0 or filled(pay-note))
  let payment-block = if show-pay {
    text(size: 0.78em, weight: "semibold", fill: colors.muted, tracking: 0.08em, upper(t(lang, "payment")))
    v(0.35em)
    for bk in banks {
      block(below: 0.8em, grid(columns: (auto, 1fr), column-gutter: 4mm, row-gutter: 0.45em,
        text(fill: colors.muted, t(lang, "bank")), md(get(bk, "bank")),
        text(fill: colors.muted, t(lang, "account")), text(weight: "semibold", md(get(bk, "account"))),
        text(fill: colors.muted, t(lang, "holder")), md(get(bk, "holder"))))
    }
    if filled(pay-note) { text(fill: colors.muted, md(pay-note)) }
  }
  let sign-heading = if kind == "purchase-order" { t(lang, "approved-by") } else if kind == "quotation" { t(lang, "closing") } else { none }
  let sign = _sign-block(signer, signer-base, lang, get(d, "place"), date, sign-heading, duty)
  if payment-block != none or sign != none {
    v(9mm)
    block(breakable: false, grid(columns: (1fr, auto), column-gutter: 10mm, payment-block, sign))
  }

  // ---- terms
  let terms = as-list(get(d, "terms"))
  if terms.len() > 0 {
    v(7mm)
    block(breakable: false, {
      text(size: 0.78em, weight: "semibold", fill: colors.muted, tracking: 0.08em, upper(t(lang, "terms")))
      v(0.3em)
      set text(size: 0.88em, fill: colors.muted)
      enum(tight: true, spacing: 0.55em, ..terms.map(md))
    })
  }
}
