# pressmark

Markdown and YAML in, print-ready PDF out. Six templates cover the documents
most people write every week, plus long-form prose:

| Template | Source | For |
|---|---|---|
| `document` | Markdown | reports, proposals, guides, SOPs, policies, minutes, contracts |
| `letter` | Markdown | formal letters, cover letters, statements, notices |
| `cv` | YAML | CVs and résumés: one ATS-safe column, or a sidebar layout |
| `invoice` | YAML | invoices, quotations, receipts (kuitansi), purchase orders |
| `slides` | Markdown | 16:9 presentations |
| `book` | Markdown | book chapters; a `book.yaml` joins them into one PDF and one EPUB |

Every template speaks English and Indonesian (`lang: en | id`), follows the
conventions of that language (block letters vs. *surat dinas*, `$1,250.00` vs.
`Rp 1.250`, amounts in words / *terbilang*), and reads your organisation's
details from one shared `brand.yaml`.

```sh
pressmark new brand                 # once: your name, logo, address, bank, colour
pressmark new invoice inv-001.yaml  # start from a template
pressmark build inv-001.yaml        # → inv-001.pdf
pressmark watch inv-001.yaml        # rebuild on every save
```

## Install

pressmark needs [Node.js](https://nodejs.org) 18+, [Typst](https://typst.app) 0.13+
and, for Markdown templates, [pandoc](https://pandoc.org) 3.1.2+. It has no npm
dependencies.

```sh
brew install typst pandoc
git clone <this repo> && cd pressmark && npm link
pressmark check
```

Inter and EB Garamond ship in `assets/fonts` and are used automatically.
Symbols the text fonts lack (chess pieces, arrows) fall back to the system's
symbol font.

## How a document is chosen and built

The file says which template it uses. Markdown files carry it in their front
matter; YAML files at the top:

```markdown
---
template: letter
lang: id
subject: Penawaran kerja sama
recipient: { name: Ibu Yoon Seo-yeon, org: Yoon The Valet }
---

Menindaklanjuti pertemuan kita …
```

```
source (.md / .yaml)
  │  Markdown body → pandoc + filters/pressmark.lua → Typst markup
  │  front matter / YAML → read by the template as data
  ▼
templates/<name>/template.typ   ← brand.yaml (nearest one, searched upwards)
  ▼
typst compile → PDF  (next to the source, or `output:`, or --out)
```

## brand.yaml

Write it once; every document in that folder and below picks it up. A document
can opt out with `brand: false` or point elsewhere with `brand: path/to/brand.yaml`.

```yaml
name: Studio Lumen
logo: assets/logo.svg       # wide logo for headers
icon: assets/icon.svg       # square mark for the centred letterhead
address: [Jl. Kemang Raya No. 18, Jakarta Selatan 12730]
phone: +62 21 555 0188
email: halo@studiolumen.example
website: studiolumen.example
tax-id: 01.234.567.8-901.000
accent: "#1f4e79"
bank:
  - { bank: BCA, account: 123 456 7890, holder: PT Studio Lumen Kreatif }
signer: { name: Muhamad Aldiansyah, title: Director, signature: assets/signature.svg }
```

## Writing Markdown for pressmark

Standard Markdown (pandoc flavour) plus a few blocks:

| Write | Get |
|---|---|
| `::: note` / `tip` / `warning` / `important` | a coloured callout |
| `::: appendix` … `:::` | headings lettered A, B, C |
| `:::: columns` + `::: column` | side-by-side columns |
| `::: stat` (first paragraph = the number) | a big figure with a caption |
| `<!-- pagebreak -->` or `\newpage` | a page break |
| `: Caption` under a table | a numbered table caption |
| `![Caption](image.png)` | a numbered figure; paths are relative to the file |

Fields in YAML may use light markup: `*bold*`, `_italic_`, links.

## Templates

Each template folder has a `README.md` with every field, a `starter` file
(what `pressmark new` copies) and the Typst source.

- [document](templates/document/README.md)
- [letter](templates/letter/README.md)
- [cv](templates/cv/README.md)
- [invoice](templates/invoice/README.md)
- [slides](templates/slides/README.md)
- [book](templates/book/README.md)

`examples/` has one of each; `npm run examples` builds them into `output/examples/`.

## Errors

pressmark checks every field name. A typo stops the build with a suggestion
instead of being silently ignored:

```
✗ proposal.md: unknown field `subtitel` in the front matter. Did you mean `subtitle`?
```

Use `--keep` to keep the generated Typst files for inspection.

## Repository layout

```
bin/pressmark.mjs        CLI entry
src/                     CLI, source reading, brand lookup, build pipeline
filters/pressmark.lua    pandoc filter: callouts, columns, slides, image paths
templates/_shared/       design tokens, i18n, money & terbilang, components
templates/<name>/        template.typ, manifest.json, starter, README.md
assets/fonts/            Inter and EB Garamond (SIL Open Font License)
examples/                one example per template, sharing examples/brand.yaml
test/                    node:test — unit, every example, edge cases
```

## Development

```sh
npm test            # unit tests, builds every example, edge cases
npm run examples    # build every example into output/examples/
```

Anything built inside this repository goes to `output/`, which git ignores
(as it does every `*.pdf`). Use `--out-dir output/scratch` for experiments.

Tests that read text from PDFs use `pdftotext` (poppler) when it is installed.
