---
template: document
lang: en
title: Online Store Development Proposal
subtitle: Prepared for Yoon The Valet
author: Studio Lumen
date: 2026-11-09
version: "1.2"
number: SL-PROP-2026-014
summary:
  Start: October 2026
  Launch: February 2027
  Price: IDR 15,000,000 (fixed), hosting excluded
  Includes: 3 months of support after launch, admin training
revisions:
  - { version: "1.0", date: 2026-10-20, author: M. Aldiansyah, change: First draft }
  - { version: "1.2", date: 2026-11-09, author: M. Aldiansyah, change: Payment terms revised to five milestones }
signatures-heading: Agreed by
signatures:
  - name: Muhamad Aldiansyah
    title: Director, Studio Lumen
    signature: assets/signature.svg
  - name: Yoon Seo-yeon
    title: Owner, Yoon The Valet
---

# What we will build

One web application: the storefront visitors see, an admin panel Yoon runs herself, and an order desk for incoming orders. Every part listed below is included in the price in [section 2](#price).

| No. | Part | Details |
|:---:|------------------|-----------------------------------------------------------|
| 1 | Storefront and catalogue | Home, boutique, product pages, search, editorial pages and policies. Pages are prepared to be indexed by search engines. |
| 2 | Admin panel | Products, stock, site copy, gallery and shipping rates, managed from a phone as well. |
| 3 | Cart and checkout | Orders complete on the site with address and shipping zone (Java, outside Java, Malaysia). The WhatsApp route stays. |
| 4 | Payments | Midtrans: QRIS, bank transfer, e-wallets and cards, matched to orders automatically. |
| 5 | Order management | Twelve order states from paid to delivered, a production queue and tracking numbers sent to customers. |

: Scope of work

::: note
Requests outside this list are handled as change requests and quoted separately. Fixing a feature that is in this list is always free.
:::

## Design principles

- **Fast on mobile.** Most visitors arrive from Instagram on a phone.
- **Self-service.** Yoon should never need us to change a price or a photo.
- **Boring infrastructure.** Managed hosting and a managed database, so nothing needs a server administrator.

# Price and payment {#price}

The price is fixed at **IDR 15,000,000**, paid in five equal milestones.

| Milestone | For | Due | Share | Amount (IDR) |
|:--:|----------------------|----------|:--:|-----------:|
| 1 | Down payment | Oct 2026 | 20% | 3,000,000 |
| 2 | Storefront and catalogue done | Nov 2026 | 20% | 3,000,000 |
| 3 | Admin, checkout and payments done | Dec 2026 | 20% | 3,000,000 |
| 4 | Acceptance testing approved | Jan 2027 | 20% | 3,000,000 |
| 5 | Site launched | Feb 2027 | 20% | 3,000,000 |
| | **Total** | | **100%** | **15,000,000** |

: Payment milestones

::: warning
If anything Yoon provides arrives late, the launch date moves by the same amount of time.
:::

# What Yoon provides

1. Access to the domain's DNS settings and an e-mail address on that domain.
2. Midtrans merchant registration and business verification, usually one to three weeks.
3. Product sizes, shipping rates per zone and opening stock.

::: appendix
# Running costs after launch

| Item | Monthly (IDR) | Notes |
|------|------:|------|
| Hosting (Vercel Pro) | 320,000 | Billed in USD; amount follows the exchange rate |
| Database (Supabase Pro) | 400,000 | Includes daily backups |
| Domain | 20,000 | Paid yearly |
:::
