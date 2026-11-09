# book

Book chapters and long-form prose, typeset for reading. One Markdown file per
chapter; each builds to its own PDF. Start with `pressmark new book`.

A `book.yaml` turns the chapters into **one book**: a PDF with title page,
contents and continuous page numbers, and optionally an EPUB.

```yaml
template: book
lang: id
title: The Sciences of the Artificial
author: Herbert A. Simon
chapters: bab-*.md        # or a list: [bab-1.md, bab-2.md]; patterns sort naturally
output: science-artificial.pdf
epub: science-artificial.epub
```

`pressmark build book.yaml` builds both. In the PDF every chapter opens on a
right-hand page; blank left-hand pages carry no running head or number; the
front matter (title page, contents) is unnumbered and chapter one starts at
page 1. The EPUB is made by pandoc from the same Markdown: one section per
chapter, a clickable contents, MathML for formulas, EB Garamond embedded, a
drop cap and small-caps lead-in where the reader supports them, and a cover
rendered from the title and author (or your own image with `cover:`).

Book-level fields: `title` (required), `subtitle`, `author`, `publisher`,
`year`, `chapters` (required), `output`, `epub`, `cover`, `toc` (default
true), `toc-title`, and every typography field below, which then applies to
all chapters. A chapter file's own `book`, `output` and `lang` are ignored
inside a book.

13×19 cm by default, EB Garamond 11 pt, justified with hyphenation (English,
Indonesian and other Typst languages), indented paragraphs without space
between them, old-style figures in text.

- **Opening page**: "Chapter I" / "Bab I" in small capitals, the title in
  italics, an optional attribution line, and no running head; the page number
  sits centred at the foot.
- **Opener**: the first paragraph gets a two-line drop cap and its first three
  words in small capitals (`opener: smallcaps` or `plain` to tone it down).
- **Running heads**: page number at the outer edge, the book title on
  left-hand pages and the chapter title on right-hand pages.
- **Body**: `##` headings in small capitals, `###` in italics, block
  quotations indented, `---` as a centred `***` section break, compact
  centred tables when every cell is short.

## Front matter

| Field | Default | Meaning |
|---|---|---|
| `title` | required | Chapter title |
| `chapter` | | Chapter number (or text, e.g. `Prolog`) |
| `numbering` | `roman` | `roman` (Chapter IV) or `arabic` (Chapter 4) |
| `chapter-label` | Chapter / Bab | Word before the number |
| `book` | | Book title for the running heads |
| `subtitle`, `attribution`, `author` | | Opening page and PDF metadata |
| `first-page` | 1 | Page number of the first page, to continue numbering across chapters |
| `size` | `13x19` | `13x19`, `a5`, `6x9` or `a4` (margins follow) |
| `opener` | `dropcap` | `dropcap`, `smallcaps` or `plain` |
| `running-head` | `true` | `false` for page numbers only, centred at the foot |
| `font`, `font-size`, `leading`, `indent`, `justify` | EB Garamond, 11pt, 0.72em, 1.1em, true | Typography |
