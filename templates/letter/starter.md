---
template: letter
lang: en                     # en (block style) | id (surat dinas, semi-block)
# mode: personal             # personal = no letterhead, uses `sender`
# letterhead: center         # left | center (kop surat) | none
place: Jakarta
date: today
number: 001/ABC/XI/2026
# attachment: 1 document
subject: Subject of the letter
recipient:
  name: Recipient Name
  title: Position
  org: Organisation
  address:
    - Street and number
    - City
# salutation: Dear Ms. Name,
# closing: Kind regards,
# signer: { name: Your Name, title: Director, signature: signature.png }
# enclosures: [Proposal]
# cc: [Finance Department]
# sender:                    # for personal letters
#   name: Your Name
#   address: City, Country
#   phone: +62 812 0000 0000
#   email: you@example.com
---

First paragraph: why you are writing.

Second paragraph: the details. Lists and **emphasis** work as in any Markdown file.

Last paragraph: what you would like the reader to do next.
