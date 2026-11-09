// Edge cases: long content, multi-page layouts and error messages.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { join } from "node:path";
import { spawnSync } from "node:child_process";
import { build } from "../src/build.mjs";
import { pageCount, pdfText, squash, tempDir } from "./helpers.mjs";

const brand = "name: Test Co\naddress: [Street 1, City]\nsigner: { name: A. Signer, title: Director }\n";

function project(files) {
  const dir = tempDir();
  for (const [name, body] of Object.entries(files)) fs.writeFileSync(join(dir, name), body);
  return dir;
}

test("invoice with 60 items breaks across pages and still adds up", () => {
  const items = Array.from({ length: 60 }, (_, i) =>
    `  - { description: "Line item ${i + 1}", qty: ${(i % 3) + 1}, unit: pcs, price: 125_000 }`).join("\n");
  const dir = project({
    "brand.yaml": brand,
    "long.yaml": `template: invoice\nlang: id\nnumber: INV-LONG\ndate: 2026-11-09\nitems:\n${items}\n`,
  });
  const r = build(join(dir, "long.yaml"));
  assert.ok(pageCount(r.pdf, fs) >= 2);
  // qty cycles 1,2,3 → 20 × 6 = 120 units × 125.000
  const text = pdfText(r.pdf);
  if (text) {
    assert.ok(squash(text).includes("Total Rp 15.000.000"));
    assert.ok(text.includes("Halaman 2 dari"));
  }
});

test("letter longer than a page gets a continuation header", () => {
  const para = "This paragraph is long enough to fill a good part of the page. ".repeat(12);
  const dir = project({
    "brand.yaml": brand,
    "long.md": `---\ntemplate: letter\nlang: en\ndate: 2026-11-09\nrecipient: { name: Jane Doe }\nsubject: Long\n---\n\n${(para + "\n\n").repeat(8)}`,
  });
  const r = build(join(dir, "long.md"));
  assert.ok(pageCount(r.pdf, fs) >= 2);
  const text = pdfText(r.pdf);
  if (text) assert.ok(text.includes("Jane Doe · November 9, 2026") && text.includes("Page 2"));
});

test("a misspelt field stops the build and suggests the right one", () => {
  const dir = project({ "a.md": "---\ntemplate: document\ntitle: X\nsubtitel: Y\n---\n\nHi\n" });
  assert.throws(() => build(join(dir, "a.md")), /unknown field `subtitel`.*Did you mean `subtitle`\?/);
});

test("missing template field explains what to add", () => {
  const dir = project({ "a.md": "# no front matter\n" });
  assert.throws(() => build(join(dir, "a.md")), (err) => /No template set/.test(err.message) && /template: document/.test(err.hint));
});

test("a YAML template given a Markdown file says so", () => {
  const dir = project({ "a.md": "---\ntemplate: invoice\n---\n" });
  assert.throws(() => build(join(dir, "a.md")), /reads a YAML file/);
});

test("invoice without a seller asks for brand.yaml", () => {
  const dir = project({ "a.yaml": "template: invoice\nnumber: X\nitems: []\n" });
  assert.throws(() => build(join(dir, "a.yaml")), /no seller/);
});

test("document without brand.yaml, with every optional block", () => {
  const dir = project({
    "a.md": [
      "---", "template: document", "brand: false", "title: Bare", "cover: true", "toc: true",
      "status: draft", "confidential: true", "---", "", "# One", "", "::: tip", "Tip", ":::", "",
      "## Two", "", "```js", "let x = 1;", "```", "",
    ].join("\n"),
  });
  const r = build(join(dir, "a.md"));
  const text = pdfText(r.pdf);
  if (text) assert.ok(text.includes("Contents") && text.includes("TIP"));
});

test("\\( … \\) math is typeset, not printed as LaTeX", () => {
  const dir = project({ "m.md": "---\ntemplate: book\ntitle: M\n---\n\nThe chance is \\((1-p)^{1000}\\) and \\(r_{ij}\\) too.\n\n\\[ x = \\frac{1}{p} \\]\n" });
  const text = pdfText(build(join(dir, "m.md")).pdf);
  if (text) assert.ok(!/\\\(|_\{|\^\{|\\frac/.test(text), text);
});

test("a bold label stays on the same page as the table after it", () => {
  const filler = "Filler paragraph that takes up a fair amount of vertical space on the page. ".repeat(6);
  const rows = Array.from({ length: 12 }, (_, i) => `| ${i} | ${i * 2} |`).join("\n");
  const md = `---\ntemplate: book\ntitle: L\n---\n\n${(filler + "\n\n").repeat(5)}**Gambar 1 — The label**\n\n| a | b |\n|--|--|\n${rows}\n`;
  const dir = project({ "l.md": md });
  const pdf = build(join(dir, "l.md")).pdf;
  if (!pdfText(pdf)) return;
  const pages = pageCount(pdf, fs);
  for (let p = 1; p <= pages; p++) {
    const t = spawnSync("pdftotext", ["-f", String(p), "-l", String(p), pdf, "-"], { encoding: "utf8" }).stdout;
    if (t.includes("The label")) assert.ok(/\b11\b/.test(t) || /\b0\b/.test(t), `label on page ${p} without its table`);
  }
});

test("book.yaml: title page, contents, chapters on odd pages, EPUB", () => {
  const chapter = (n, title) => `---\ntemplate: book\nchapter: ${n}\ntitle: ${title}\n---\n\n` +
    ("A paragraph of the chapter that is long enough to wrap over several lines of text. ".repeat(8) + "\n\n").repeat(n === 1 ? 9 : 3);
  const dir = project({
    "ch-1.md": chapter(1, "First Chapter"),
    "ch-2.md": chapter(2, "Second Chapter"),
    "ch-10.md": chapter(10, "Tenth Chapter"),
    "book.yaml": "template: book\ntitle: The Book\nauthor: A. Writer\nchapters: ch-*.md\nepub: the-book.epub\n",
  });
  const r = build(join(dir, "book.yaml"));
  const text = pdfText(r.pdf);
  if (text) {
    const flat = squash(text);
    assert.ok(flat.includes("The Book") && flat.includes("Contents"));
    // Natural order: ch-2 before ch-10.
    assert.ok(flat.indexOf("Second Chapter") < flat.indexOf("Tenth Chapter"));
    assert.ok(flat.includes("Chapter X"));
  }
  assert.ok(r.epub && fs.existsSync(r.epub));
  const list = spawnSync("unzip", ["-l", r.epub], { encoding: "utf8" }).stdout;
  if (list) assert.ok(list.includes("ch003.xhtml") && list.includes("EBGaramond-Regular.otf"));
});

test("book.yaml without chapters explains what to add", () => {
  const dir = project({ "book.yaml": "template: book\ntitle: Empty\n" });
  assert.throws(() => build(join(dir, "book.yaml")), /has no chapters/);
});
