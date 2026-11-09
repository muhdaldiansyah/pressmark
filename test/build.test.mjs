// Builds every example and checks the text that ends up in the PDF.
// Text checks need pdftotext (poppler); without it only the build is checked.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { join } from "node:path";
import { build } from "../src/build.mjs";
import { ROOT } from "../src/paths.mjs";
import { pageCount, pdfText, squash, tempDir } from "./helpers.mjs";

const out = tempDir();
const ex = (f) => join(ROOT, "examples", f);

function built(file) {
  const r = build(ex(file), { out: join(out, file.replace(/\.\w+$/, ".pdf")) });
  assert.ok(fs.existsSync(r.pdf));
  return { ...r, text: pdfText(r.pdf), pages: pageCount(r.pdf, fs) };
}

function has(text, ...needles) {
  if (text === null) return;
  const flat = squash(text);
  for (const n of needles) assert.ok(flat.includes(n), `expected PDF text to contain "${n}"`);
}

test("document: title block, numbered headings, captions, appendix, signatures", () => {
  const r = built("proposal.md");
  has(r.text, "Online Store Development Proposal", "1 What we will build", "Table 1. Scope of work",
    "A Running costs after launch", "Agreed by", "Page 1 of 2");
});

test("letter (id): letterhead, nomor/hal, Yth., tembusan", () => {
  const r = built("surat-penawaran.md");
  has(r.text, "STUDIO LUMEN", "Nomor", "041/SL/XI/2026", "Jakarta, 9 November 2026", "Yth.",
    "Dengan hormat,", "Hormat kami,", "Tembusan:");
  assert.equal(r.pages, 1);
});

test("letter (en, personal): sender header, subject, enclosures", () => {
  const r = built("cover-letter.md");
  has(r.text, "Nadia Prameswari", "November 9, 2026", "Subject: Application for Senior Product Designer",
    "Dear Ms. Weber,", "Sincerely,", "Enclosures: CV, Portfolio");
});

test("cv: both layouts build on one page", () => {
  for (const f of ["cv.yaml", "cv-sidebar.yaml"]) {
    const r = built(f);
    has(r.text, "Nadia Prameswari", "EXPERIENCE", "Mar 2022 – Present", "Kirana Pay");
    assert.equal(r.pages, 1, f);
  }
});

test("invoice: line discount, PPN with DPP 11/12, paid and balance, terbilang", () => {
  const r = built("invoice.yaml");
  has(r.text, "Rp 972.000", "Subtotal Rp 6.972.000", "PPN 12% × 11/12 Rp 766.920",
    "Total Rp 7.738.920", "Rp 4.738.920",
    "Empat juta tujuh ratus tiga puluh delapan ribu sembilan ratus dua puluh rupiah");
});

test("quotation: USD with cents, percentage discount, no bank details from brand", () => {
  const r = built("quotation.yaml");
  has(r.text, "Quotation", "Valid until", "$7,420.00", "Discount 5% −$731.00", "Total $13,889.00");
  if (r.text !== null) assert.ok(!r.text.includes("Bank Central Asia"));
});

test("receipt: classic kuitansi with stamp duty above Rp5,000,000", () => {
  const r = built("kuitansi.yaml");
  has(r.text, "Kuitansi", "Telah terima dari", "Enam juta enam ratus enam puluh ribu rupiah", "Rp 6.660.000", "Meterai");
});

test("slides: title, section and content slides, notes left out", () => {
  const r = built("slides.md");
  assert.equal(r.pages, 9);
  has(r.text, "Rebuilding the Yoon The Valet store", "Where we are", "3 hours", "Questions?");
  if (r.text !== null) assert.ok(!r.text.includes("Keep this under two minutes"));
});

test("book: chapter opening, drop cap lead-in, running heads, compact table", () => {
  const r = built("chapter.md");
  has(r.text, "Membaca Pelan", "Contoh bab untuk template book");
  if (r.text !== null) {
    // Drop cap "A" is set apart; the lead-in follows in small caps.
    assert.ok(/A\s*da cara membaca|ADA CARA MEMBACA|Ada cara membaca/i.test(squash(r.text)));
    if (r.pages > 1) assert.ok(r.text.includes("Catatan tentang Membaca"));
  }
});
