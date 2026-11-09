// pressmark — money
// Exact arithmetic with Typst's `decimal`, currency formatting per language,
// and amounts in words (Indonesian "terbilang" and English).

/// Any YAML number or numeric string to a decimal.
/// Strings may use "_" or spaces as visual separators: "15_000_000".
#let dec(x) = {
  if x == none { return decimal("0") }
  if type(x) == decimal { return x }
  if type(x) == int { return decimal(x) }
  if type(x) == float { return decimal(str(x)) }
  let s = str(x).replace("_", "").replace(" ", "").trim()
  if s.ends-with("%") { s = s.slice(0, -1) }
  decimal(s)
}

/// True for "10%"-style values.
#let is-percent(x) = type(x) == str and x.trim().ends-with("%")

#let _symbols = (
  IDR: "Rp", USD: "$", EUR: "€", GBP: "£", JPY: "¥", SGD: "S$",
  MYR: "RM", AUD: "A$", CNY: "¥", INR: "₹",
)
#let _zero-decimal = ("IDR", "JPY", "KRW", "VND")

/// Decimal places used for `currency` unless overridden.
#let currency-digits(currency) = if currency in _zero-decimal { 0 } else { 2 }

/// Round to the currency's precision.
#let round-money(x, digits) = calc.round(dec(x), digits: digits)

#let _group(int-str, sep) = {
  let chars = int-str.clusters()
  let out = ""
  for (i, c) in chars.enumerate() {
    if i > 0 and calc.rem(chars.len() - i, 3) == 0 { out += sep }
    out += c
  }
  out
}

/// Plain number with grouping: 15000000 → "15.000.000" (id) / "15,000,000" (en).
#let fmt-number(x, lang, digits: 0) = {
  let v = round-money(x, digits)
  let neg = v < decimal("0")
  if neg { v = -v }
  let s = str(v)
  let (whole, frac) = if s.contains(".") { s.split(".") } else { (s, "") }
  let (gsep, dsep) = if lang == "id" { (".", ",") } else { (",", ".") }
  let out = _group(whole, gsep)
  if digits > 0 {
    while frac.len() < digits { frac += "0" }
    out += dsep + frac.slice(0, digits)
  }
  (if neg { "−" } else { "" }) + out
}

/// Currency amount: "Rp 15.000.000", "$1,250.00".
#let fmt-money(x, currency, lang, digits: auto) = {
  let d = if digits == auto { currency-digits(currency) } else { digits }
  let n = fmt-number(x, lang, digits: d)
  let sym = _symbols.at(currency, default: currency)
  let neg = n.starts-with("−")
  let body = if neg { n.slice("−".len()) } else { n }
  let spaced = sym.len() > 1 and not sym.ends-with("$")
  (if neg { "−" } else { "" }) + sym + (if spaced { " " } else { "" }) + body
}

// ---------------------------------------------------------------- words

#let _id-ones = ("", "satu", "dua", "tiga", "empat", "lima", "enam", "tujuh",
  "delapan", "sembilan", "sepuluh", "sebelas")

#let _id-words(n) = {
  if n < 12 { return _id-ones.at(n) }
  if n < 20 { return _id-words(n - 10) + " belas" }
  if n < 100 { return _id-words(calc.quo(n, 10)) + " puluh " + _id-words(calc.rem(n, 10)) }
  if n < 200 { return "seratus " + _id-words(n - 100) }
  if n < 1000 { return _id-words(calc.quo(n, 100)) + " ratus " + _id-words(calc.rem(n, 100)) }
  if n < 2000 { return "seribu " + _id-words(n - 1000) }
  let scales = ((1000000000000, "triliun"), (1000000000, "miliar"), (1000000, "juta"), (1000, "ribu"))
  for (size, name) in scales {
    if n >= size {
      return _id-words(calc.quo(n, size)) + " " + name + " " + _id-words(calc.rem(n, size))
    }
  }
}

#let _en-small = ("", "one", "two", "three", "four", "five", "six", "seven",
  "eight", "nine", "ten", "eleven", "twelve", "thirteen", "fourteen", "fifteen",
  "sixteen", "seventeen", "eighteen", "nineteen")
#let _en-tens = ("", "", "twenty", "thirty", "forty", "fifty", "sixty",
  "seventy", "eighty", "ninety")

#let _en-words(n) = {
  if n < 20 { return _en-small.at(n) }
  if n < 100 {
    let r = calc.rem(n, 10)
    return _en-tens.at(calc.quo(n, 10)) + (if r > 0 { "-" + _en-small.at(r) } else { "" })
  }
  if n < 1000 {
    return _en-small.at(calc.quo(n, 100)) + " hundred " + _en-words(calc.rem(n, 100))
  }
  let scales = ((1000000000000, "trillion"), (1000000000, "billion"), (1000000, "million"), (1000, "thousand"))
  for (size, name) in scales {
    if n >= size {
      return _en-words(calc.quo(n, size)) + " " + name + " " + _en-words(calc.rem(n, size))
    }
  }
}

#let _currency-words = (
  id: (IDR: ("rupiah", "sen"), USD: ("dolar Amerika Serikat", "sen"),
    EUR: ("euro", "sen"), SGD: ("dolar Singapura", "sen"), MYR: ("ringgit", "sen")),
  en: (IDR: ("rupiah", "sen"), USD: ("US dollars", "cents"), EUR: ("euros", "cents"),
    GBP: ("pounds sterling", "pence"), SGD: ("Singapore dollars", "cents"),
    MYR: ("ringgit", "sen")),
)

#let _clean(s) = s.replace(regex("\s+"), " ").trim()
#let _capitalize(s) = if s.len() == 0 { s } else { upper(s.first()) + s.slice(s.first().len()) }

/// Amount in words: "Lima belas juta rupiah", "One thousand US dollars and 50 cents".
#let in-words(x, currency, lang, digits: auto) = {
  let d = if digits == auto { currency-digits(currency) } else { digits }
  let v = calc.abs(round-money(x, d))
  let whole = int(calc.floor(v))
  let frac = int(calc.round((v - decimal(whole)) * calc.pow(decimal(10), d)))
  let table = _currency-words.at(lang, default: _currency-words.en)
  let (major, minor) = table.at(currency, default: (currency, ""))
  if lang == "id" {
    let w = if whole == 0 { "nol" } else { _id-words(whole) }
    let s = w + " " + major
    if frac > 0 { s += " " + _id-words(frac) + " " + minor }
    _capitalize(_clean(s))
  } else {
    let w = if whole == 0 { "zero" } else { _en-words(whole) }
    let s = w + " " + major
    if frac > 0 { s += " and " + _en-words(frac) + " " + minor }
    _capitalize(_clean(s))
  }
}
