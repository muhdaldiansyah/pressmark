# cv

CVs and résumés from one YAML file. Start with `pressmark new cv`.

## Layouts

- **`single`** (default) — one column; reading order equals visual order, no
  text in tables or images, no letter-spaced headings. This is what applicant
  tracking systems (ATS) parse best.
- **`sidebar`** — contact details and sections marked `side: true` in a tinted
  left column. Looks more designed; some ATS read the two columns out of order,
  so send the single layout to online application forms.

Both use A4, Inter 10 pt (9.5 pt in the sidebar), and a small running header
with your name from page 2.

## Fields

| Field | Meaning |
|---|---|
| `name` | Required |
| `headline` | Line under the name: role and strongest area |
| `contact` | `location`, `phone`, `email`, `website`, `linkedin`, `github`, `links: [{label, url, text}]` — all clickable |
| `photo` | Optional round photo. Common in Indonesia; leave it out for most international applications |
| `summary` | Short profile paragraph, shown first (`summary-title` renames it) |
| `sections` | List of sections, below |
| `layout`, `lang`, `accent`, `font`, `font-size`, `paper`, `footer` | Options |

A **section** has a `title` and any of:

- `entries` — jobs, education, projects: `{title, org, location, date | start + end, url, text, bullets}`.
  `start`/`end` take `YYYY-MM`; `end: present` prints Present / Sekarang.
- `groups` — skills: `[{label, items: [...]}]`, printed as `Label  item, item, item`.
- `items` — a plain list; `inline: true` prints it on one line.
- `text` — a paragraph.
- `side: true` — put the section in the sidebar (sidebar layout only).

Text fields accept `*bold*` and `_italic_`.
