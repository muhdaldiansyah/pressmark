// Edge cases: long content, multi-page layouts and error messages.
import { test } from "node:test";
import assert from "node:assert/strict";
import fs from "node:fs";
import { join } from "node:path";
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
