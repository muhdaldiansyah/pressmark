# Changelog

## Unreleased

- New `book` template: chapters typeset for reading (13×19 cm, EB Garamond,
  drop cap, running heads, hyphenated justified text).
- `book.yaml` joins chapter files into one book: PDF with title page,
  contents and continuous numbering, plus an EPUB with a generated cover.
- `\( … \)` and `\[ … \]` math in Markdown is typeset.
- A bold label paragraph ("**Figure 7 — …**") stays on the page of the table
  or code block that follows it; code blocks have no gaps between lines, so
  box-drawing diagrams join up.
- Tables whose cells are all short stay compact and centred instead of
  stretching to the text width.
- Symbol fallback fonts for glyphs the text fonts lack (e.g. chess pieces).

## 0.1.0 — 2026-11-09

First version.

- Templates: `document`, `letter`, `cv`, `invoice`, `slides`.
- English and Indonesian conventions and labels.
- Shared `brand.yaml`, found automatically in parent folders.
- Exact invoice arithmetic (decimals), taxes with a taxable-base fraction, amounts in words.
- Field-name checking with suggestions.
- CLI: `build` (with `--out` or `--out-dir`), `watch`, `new`, `templates`, `check`.
