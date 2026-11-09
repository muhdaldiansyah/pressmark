# document

Reports, proposals, guides, SOPs, policies, minutes and contracts.
Source: Markdown with YAML front matter. Start with `pressmark new document`.

A4, Inter 10.5 pt, ragged right, numbered headings, light ruled tables with
captions, callouts, footnotes, "Page X of Y". Page 2 onwards gets a running
header (title left, number or brand right).

## Front matter

| Field | Default | Meaning |
|---|---|---|
| `title` | required | Document title |
| `subtitle` | | Line under the title |
| `author`, `date`, `version`, `number` | | Shown under the title (and on the cover). `date`: `YYYY-MM-DD`, `YYYY-MM` or `today` |
| `lang` | `en` | `en` or `id`: labels, date format, figure/table names |
| `summary` | | Key facts in a shaded box under the title. A mapping (`Label: value`) or a list of `{label, value}` |
| `cover` | `false` | Full cover page instead of the title block |
| `toc`, `toc-depth` | `false`, `2` | Table of contents |
| `numbered` | `true` | Number headings `1`, `1.1`, `1.1.1` |
| `status` | | `draft` adds a DRAFT watermark |
| `confidential` | `false` | Marks the header and footer as confidential |
| `watermark` | | Any watermark text |
| `revisions` | | Revision history table: list of `{version, date, author, change}` |
| `signatures` | | Signature blocks at the end: list of `{name, title, org, id, signature}` |
| `signatures-heading` | | Line above each signature, e.g. `Agreed by` |
| `header` | title / number | `{left, right}` running header text |
| `footer` | | Text at the bottom left |
| `accent`, `font`, `font-size`, `paper`, `justify` | brand / Inter / 10.5pt / a4 / false | Design overrides |
| `brand`, `output` | | See the main README |

## Body

Standard Markdown, plus `::: note|tip|warning|important`, `::: appendix`,
`:::: columns`, `<!-- pagebreak -->`. Table captions go on a line starting with
`: ` under the table. Column widths follow the dashes in the separator row of a
pipe table when any cell is long; otherwise the last column takes the rest.
