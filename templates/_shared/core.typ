// pressmark — shared core
// Design tokens, i18n labels, and helpers for reading YAML data.
// Every template imports this file; nothing here produces output.

// ---------------------------------------------------------------- tokens

#let colors = (
  ink: rgb("#1b1f24"),
  muted: rgb("#5d6670"),
  faint: rgb("#8a939c"),
  rule: rgb("#d5dae0"),
  fill: rgb("#f3f5f7"),
  accent: rgb("#1f4e79"),
  good: rgb("#1e7a46"),
  bad: rgb("#b42318"),
  warn: rgb("#a15c07"),
)

#let fonts = (
  sans: "Inter",
  serif: "Libertinus Serif",
  mono: "DejaVu Sans Mono",
  // Fallbacks for symbols the text fonts lack (chess pieces, arrows, …),
  // tried in order; missing families are skipped.
  symbols: ("Apple Symbols", "Segoe UI Symbol", "Noto Sans Symbols 2", "DejaVu Sans"),
)

/// Font list: the chosen family, a fallback family, then symbol fonts.
#let font-stack(main, fallback) = (main, fallback) + fonts.symbols

// ---------------------------------------------------------------- i18n

#let _labels = (
  en: (
    page: "Page", of: "of", contents: "Contents", appendix: "Appendix",
    figure: "Figure", table: "Table",
    note: "Note", tip: "Tip", warning: "Warning", important: "Important",
    author: "Author", date: "Date", version: "Version", status: "Status",
    number: "No.", revisions: "Revision history", change: "Change",
    confidential: "Confidential", draft: "Draft",
    attachment: "Enclosure", subject: "Subject", cc: "cc",
    salutation: "Dear Sir or Madam,", dear: "Dear", closing: "Sincerely,",
    closing-personal: "Sincerely,", continued: "continued",
    quotation: "Quotation", invoice: "Invoice", receipt: "Receipt",
    purchase-order: "Purchase Order",
    bill-to: "Bill to", prepared-for: "Prepared for", vendor: "Vendor",
    received-from: "Received from", ship-to: "Ship to", from: "From",
    issued: "Date", due: "Due date", valid-until: "Valid until",
    reference: "Reference",
    description: "Description", qty: "Qty", unit: "Unit",
    price: "Unit price", amount: "Amount",
    subtotal: "Subtotal", discount: "Discount", total: "Total",
    paid: "Paid", balance: "Balance due", in-words: "Amount in words",
    payment: "Payment", bank: "Bank", account: "Account no.",
    holder: "Account name", notes: "Notes", terms: "Terms",
    stamp-paid: "PAID", stamp-overdue: "OVERDUE", stamp-draft: "DRAFT",
    stamp-void: "VOID",
    sum-of: "The sum of", for-payment-of: "For payment of",
    stamp-duty: "Stamp duty", tax-id: "Tax ID",
    contact: "Contact", present: "Present",
    approved-by: "Approved by",
  ),
  id: (
    page: "Halaman", of: "dari", contents: "Daftar Isi", appendix: "Lampiran",
    figure: "Gambar", table: "Tabel",
    note: "Catatan", tip: "Tips", warning: "Peringatan", important: "Penting",
    author: "Penulis", date: "Tanggal", version: "Versi", status: "Status",
    number: "Nomor", revisions: "Riwayat revisi", change: "Perubahan",
    confidential: "Rahasia", draft: "Draf",
    attachment: "Lampiran", subject: "Hal", cc: "Tembusan",
    salutation: "Dengan hormat,", dear: "Yth.", closing: "Hormat kami,",
    closing-personal: "Hormat saya,", continued: "lanjutan",
    quotation: "Penawaran Harga", invoice: "Invoice", receipt: "Kuitansi",
    purchase-order: "Pesanan Pembelian",
    bill-to: "Ditagihkan kepada", prepared-for: "Ditujukan kepada",
    vendor: "Pemasok", received-from: "Telah terima dari",
    ship-to: "Dikirim ke", from: "Dari",
    issued: "Tanggal", due: "Jatuh tempo", valid-until: "Berlaku sampai",
    reference: "Referensi",
    description: "Deskripsi", qty: "Jml", unit: "Satuan",
    price: "Harga satuan", amount: "Jumlah",
    subtotal: "Subtotal", discount: "Diskon", total: "Total",
    paid: "Dibayar", balance: "Sisa tagihan", in-words: "Terbilang",
    payment: "Pembayaran", bank: "Bank", account: "No. rekening",
    holder: "Atas nama", notes: "Catatan", terms: "Syarat dan ketentuan",
    stamp-paid: "LUNAS", stamp-overdue: "JATUH TEMPO", stamp-draft: "DRAF",
    stamp-void: "BATAL",
    sum-of: "Uang sejumlah", for-payment-of: "Untuk pembayaran",
    stamp-duty: "Meterai", tax-id: "NPWP",
    contact: "Kontak", present: "Sekarang",
    approved-by: "Disetujui oleh",
  ),
)

/// Label for `key` in `lang`, falling back to English, then to the key.
#let t(lang, key) = {
  let table = _labels.at(lang, default: _labels.en)
  table.at(key, default: _labels.en.at(key, default: key))
}

// ---------------------------------------------------------------- data

/// Safe lookup: works on non-dictionaries and missing keys.
#let get(d, key, default: none) = {
  if type(d) == dictionary { d.at(key, default: default) } else { default }
}

/// True when a value is present and not empty.
#let filled(v) = v != none and v != "" and v != () and v != (:)

/// Plain text of a value for PDF metadata; none becomes "".
#let plain(v) = if v == none { "" } else { str(v) }

/// Normalise "a value or a list of values" to a list.
#let as-list(v) = {
  if v == none { () } else if type(v) == array { v } else { (v,) }
}

/// Resolve a path from YAML relative to the directory it came from.
#let resolve(base, p) = {
  if p == none { return none }
  let s = str(p)
  if s.starts-with("/") { s } else { base + s }
}

/// Render a YAML string as Typst markup so *bold*, _italic_ and links work,
/// while characters that would start code (#, $, @, <, `, comments) stay literal.
/// Non-string values pass through unchanged.
#let md(s) = {
  if s == none { return none }
  if type(s) == int or type(s) == float or type(s) == decimal { return [#s] }
  if type(s) != str { return s }
  let safe = s
    .replace("\\", "\\\\")
    .replace("#", "\\#")
    .replace("$", "\\$")
    .replace("@", "\\@")
    .replace("<", "\\<")
    .replace(">", "\\>")
    .replace("`", "\\`")
    .replace("/*", "\\/*")
    .replace(regex("(^|[^:])//"), m => m.captures.at(0) + "\\/\\/")
  eval(safe, mode: "markup")
}

/// Multi-line value (string with newlines, or list) as lines of content.
#let lines(v) = {
  let items = if type(v) == array { v } else if type(v) == str { v.split("\n") } else { as-list(v) }
  items.filter(filled).map(md).join(linebreak())
}

// ---------------------------------------------------------------- dates

#let _months = (
  en: ("January", "February", "March", "April", "May", "June", "July",
    "August", "September", "October", "November", "December"),
  id: ("Januari", "Februari", "Maret", "April", "Mei", "Juni", "Juli",
    "Agustus", "September", "Oktober", "November", "Desember"),
)
#let _months-short = (
  en: ("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"),
  id: ("Jan", "Feb", "Mar", "Apr", "Mei", "Jun", "Jul", "Agu", "Sep", "Okt", "Nov", "Des"),
)

/// Format "2026-11-09", "2026-11", "today" or a datetime for `lang`.
/// Anything else is returned as written. `short` abbreviates the month.
#let fmt-date(d, lang, short: false) = {
  if d == none { return none }
  let table = if short { _months-short } else { _months }
  let names = table.at(lang, default: table.en)
  let parts = if type(d) == datetime {
    (d.year(), d.month(), d.day())
  } else if str(d) == "today" {
    let n = datetime.today()
    (n.year(), n.month(), n.day())
  } else {
    let m = str(d).trim().match(regex("^(\d{4})-(\d{1,2})(?:-(\d{1,2}))?$"))
    if m == none { return str(d) }
    let day = m.captures.at(2)
    (int(m.captures.at(0)), int(m.captures.at(1)), if day == none { none } else { int(day) })
  }
  let (y, mo, day) = parts
  let month = names.at(mo - 1)
  if day == none { month + " " + str(y) }
  else if lang == "en" { month + " " + str(day) + ", " + str(y) }
  else { str(day) + " " + month + " " + str(y) }
}

// ---------------------------------------------------------------- validation

#let _distance(a, b) = {
  let a = a.clusters()
  let b = b.clusters()
  let prev = range(b.len() + 1)
  for i in range(a.len()) {
    let cur = (i + 1,)
    for j in range(b.len()) {
      let cost = if a.at(i) == b.at(j) { 0 } else { 1 }
      cur.push(calc.min(cur.at(j) + 1, prev.at(j + 1) + 1, prev.at(j) + cost))
    }
    prev = cur
  }
  prev.last()
}

/// Stop with a readable message when `data` has a key not in `allowed`.
#let check-keys(data, allowed, where) = {
  if type(data) != dictionary { return }
  for key in data.keys() {
    if key not in allowed {
      let best = allowed.sorted(key: k => _distance(k, key)).first()
      let hint = if _distance(best, key) <= 3 { " Did you mean `" + best + "`?" } else { "" }
      panic("pressmark: unknown field `" + key + "` in " + where + "." + hint)
    }
  }
}

/// Stop with a readable message when a required field is missing.
#let require(data, key, where) = {
  if not filled(get(data, key)) {
    panic("pressmark: missing required field `" + key + "` in " + where + ".")
  }
}

// ---------------------------------------------------------------- brand

/// Normalised brand: the YAML from brand.yaml merged with document overrides.
/// `brand` is (data: dictionary, base: "/dir/") as passed in by the CLI.
#let brand-info(brand, override: none) = {
  let data = get(brand, "data", default: (:))
  if data == none { data = (:) }
  if type(override) == dictionary { data += override }
  let base = get(brand, "base", default: "")
  let accent = get(data, "accent")
  (
    name: get(data, "name"),
    tagline: get(data, "tagline"),
    logo: resolve(base, get(data, "logo")),
    icon: resolve(base, get(data, "icon", default: get(data, "logo"))),
    address: get(data, "address"),
    phone: get(data, "phone"),
    email: get(data, "email"),
    website: get(data, "website"),
    tax-id: get(data, "tax-id"),
    accent: if accent == none { colors.accent } else { rgb(accent) },
    font: get(data, "font", default: fonts.sans),
    bank: as-list(get(data, "bank")),
    signer: get(data, "signer"),
    base: base,
  )
}

/// Contact line items (phone, email, website) that are present.
#let contact-items(b) = {
  let out = ()
  if filled(b.phone) { out.push(md(b.phone)) }
  if filled(b.email) { out.push(link("mailto:" + str(b.email), str(b.email))) }
  if filled(b.website) {
    let w = str(b.website)
    let url = if w.starts-with("http") { w } else { "https://" + w }
    out.push(link(url, w.replace(regex("^https?://"), "")))
  }
  out
}
