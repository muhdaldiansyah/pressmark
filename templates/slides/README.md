# slides

16:9 presentations from Markdown. Start with `pressmark new slides`.

## Structure

| Write | Get |
|---|---|
| front matter `title`, `subtitle`, `author`, `date` | Title slide (`title-slide: false` to skip) |
| `# Heading` | Section slide on the accent colour |
| `## Heading` | Content slide with that title |
| `---` | Content slide without a title |
| `## Heading {.center}` | Content centred on the slide |
| `## Heading {.bleed}` + one image | Image fills the slide, title over it |
| `::: notes` | Speaker notes, left out of the PDF |
| `:::: columns` / `::: column` | Columns |
| `::: stat` | Big number; first paragraph is the number |

Callouts, tables, code and quotes work as in documents, at slide size.
A slide whose content is too long continues on an extra page: split it.

## Fields

`theme` (`light` | `dark`), `accent`, `font`, `font-size` (default 20pt),
`footer` (default: the title), `numbers` (slide numbers, default true),
`aspect` (`16:9` | `4:3`), `lang`, `brand`, `output`.
