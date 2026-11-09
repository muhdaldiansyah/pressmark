---
template: document
lang: en                     # en | id
title: Document title
subtitle: One line on what this is and who it is for
author: Your Name
date: today                  # YYYY-MM-DD, YYYY-MM or today
# version: "1.0"
# number: DOC-001
# status: draft              # draft adds a DRAFT watermark
# confidential: true
# cover: true                # full cover page instead of a title block
# toc: true                  # table of contents
# numbered: false            # turn off heading numbers
summary:                     # key facts under the title (optional)
  Owner: Your Name
  Decision needed by: 30 November 2026
# revisions:
#   - { version: "1.0", date: 2026-11-09, author: You, change: First version }
# signatures:
#   - { name: Your Name, title: Director }
---

# Background

Write in plain Markdown. **Bold**, *italic*, [links](https://example.com), footnotes[^1] and tables all work.

::: note
Callouts: `::: note`, `::: tip`, `::: warning` or `::: important`.
:::

| Item | Owner | Due |
|------|-------|----:|
| First task | Ana | 12 Nov |
| Second task | Budi | 19 Nov |

: A table caption goes on the line below the table

# Proposal

## Details

1. Numbered lists
2. Work as expected

<!-- pagebreak -->

::: appendix
# Supporting data

Appendix headings are lettered A, B, C.
:::

[^1]: Footnotes go at the bottom of the page.
