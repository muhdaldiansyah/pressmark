# letter

Formal letters, cover letters, statements and notices.
Source: Markdown body with YAML front matter. Start with `pressmark new letter`.

## Conventions

`lang` picks the convention:

- **`id`** — *surat dinas*: Nomor / Lampiran / Hal on the left with place and
  date on the right, `Yth.` recipient, `Dengan hormat,`, position above the
  signature and the name underlined, `Tembusan:` numbered at the end.
- **`en`** — block letter: reference, date, recipient, `Subject:`,
  `Dear …,`, `Sincerely,`, `Enclosures:`, `cc:`.

`mode` picks the sender:

- **`organization`** (default when a brand exists) — letterhead from `brand.yaml`.
  `letterhead: left` (logo left, contacts right), `center` (classic *kop surat*
  with the square `icon` and a double rule) or `none` (pre-printed paper).
- **`personal`** — your name and contact line, same style as the cv template.
  Used automatically when there is no brand or when `sender` is set.

Pages after the first get a small header with the recipient, date and page.

## Front matter

| Field | Meaning |
|---|---|
| `date` | `YYYY-MM-DD` or `today` (default) |
| `place` | City before the date: `Jakarta, 9 November 2026` |
| `number`, `attachment`, `subject` | Nomor, Lampiran, Hal (id) / Reference, Subject (en) |
| `recipient` | `{name, title, org, address, at}` or a list of lines |
| `salutation`, `closing` | Override `Dengan hormat,` / `Dear Name,` and `Hormat kami,` / `Sincerely,` |
| `signer` / `signers` | `{name, title, id, signature}`; defaults to `signer` in brand.yaml. Several signers sit side by side |
| `cc` | List: Tembusan / cc |
| `enclosures` | List (en) |
| `sender` | Personal mode: `{name, headline, address, phone, email, website}` |
| `mode`, `letterhead`, `style` | See above. `style: block` or `semi-block` |
| `accent`, `font`, `font-size`, `paper`, `justify` | Design overrides |
