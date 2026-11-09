# invoice

Invoices, quotations, receipts and purchase orders from one YAML file.
Start with `pressmark new invoice`. The seller comes from `brand.yaml`
(override or replace it with `seller:`).

Every amount is computed by the template with exact decimals, so totals,
taxes and the amount in words always agree with the lines.

## Types

| `type` | Title (en / id) | Differences |
|---|---|---|
| `invoice` | Invoice | `due` date, bank details from brand.yaml, `paid` → balance due |
| `quotation` | Quotation / Penawaran Harga | `valid-until`, signed "Sincerely" / "Hormat kami" |
| `receipt` | Receipt / Kuitansi | Without `items`: classic kuitansi (received from, amount in words, for). Stamp-duty box when IDR and above 5,000,000 |
| `purchase-order` | Purchase Order / Pesanan Pembelian | `client` is the vendor; signature "Approved by" |

## Fields

| Field | Meaning |
|---|---|
| `number` | Required |
| `date` | `YYYY-MM-DD` or `today` (default) |
| `due`, `valid-until`, `reference` | Shown in the header block |
| `currency`, `decimals` | ISO code (`IDR`, `USD`, `EUR`, `SGD`, `MYR` …). IDR and JPY default to 0 decimals, others 2 |
| `client`, `ship-to` | `{name, attention, address, tax-id, email, phone}` |
| `subject`, `intro` | Line(s) above the items |
| `items` | `[{description, detail, qty, unit, price, discount}]`. `discount`: `10%` or an amount. Numbers may use `_` as separator: `15_000_000` |
| `discount` | Whole-invoice discount: `5%` or an amount |
| `taxes` | `[{name, rate, base}]`. `rate: 11%`; `base: 11/12` taxes a fraction of the amount (PPN *DPP nilai lain*); a negative rate withholds |
| `fees` | `[{label, amount}]` after tax, e.g. shipping |
| `paid` | Amount received; adds Paid and Balance due |
| `amount`, `for` | Receipt without items: the amount and what it pays for |
| `status` | `draft` (watermark), `paid`, `overdue`, `void` (stamp) |
| `payment` | `{bank: [{bank, account, holder}], note}` or just a note |
| `notes`, `terms` | Text and a numbered list |
| `signer`, `signature`, `place` | Signature block; `signature: false` hides it |
| `in-words` | Amount in words; default on for `lang: id` and receipts |
| `stamp-duty` | Force the *meterai* box on or off |
| `seller` | Overrides brand.yaml fields for this document |

## Not a tax invoice

An Indonesian *Faktur Pajak* is issued through the tax office's system; this
template does not replace it. Check current PPN and stamp-duty rules before
relying on the defaults — `rate`, `base` and `stamp-duty` are all yours to set.
