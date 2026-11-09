import { test } from "node:test";
import assert from "node:assert/strict";
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { splitFrontMatter, topLevelFields, topLevelList, readSource } from "../src/source.mjs";
import { roman } from "../src/book.mjs";
import { findBrandUpwards, resolveBrand } from "../src/brand.mjs";
import { outputPath, renderMain, typstString } from "../src/build.mjs";
import { getTemplate, listTemplates } from "../src/templates.mjs";
import { tempDir } from "./helpers.mjs";

test("front matter is split from the body", () => {
  const { front, body } = splitFrontMatter("---\ntemplate: letter\ntitle: Hi\n---\n\nBody text\n");
  assert.equal(front, "template: letter\ntitle: Hi");
  assert.equal(body, "\nBody text\n");
});

test("files without front matter have an empty front", () => {
  assert.deepEqual(splitFrontMatter("# Just markdown"), { front: "", body: "# Just markdown" });
});

test("top-level fields: quotes, comments, nesting and block scalars", () => {
  const f = topLevelFields([
    'template: invoice   # the kind',
    'output: "out/My File.pdf"',
    "brand: false",
    "client:",
    "  name: Nested Is Ignored",
    "notes: >-",
    "  folded",
  ].join("\n"));
  assert.deepEqual(f, { template: "invoice", output: "out/My File.pdf", brand: "false" });
});

test("readSource rejects unknown extensions with a hint", () => {
  const dir = tempDir();
  const p = join(dir, "x.txt");
  writeFileSync(p, "hello");
  assert.throws(() => readSource(p), /Unsupported file type/);
});

test("brand.yaml is found in a parent folder and can be turned off", () => {
  const root = tempDir();
  const deep = join(root, "a", "b");
  mkdirSync(deep, { recursive: true });
  writeFileSync(join(root, "brand.yaml"), "name: X\n");
  assert.equal(findBrandUpwards(deep), join(root, "brand.yaml"));
  assert.equal(resolveBrand({ dir: deep + "/", fields: { brand: "false" } }), null);
  assert.throws(() => resolveBrand({ dir: deep + "/", fields: { brand: "missing.yaml" } }), /Brand file not found/);
});

test("output path: --out, then output field, then next to the source; --out-dir moves it", () => {
  const src = { path: "/w/doc.md", dir: "/w/", ext: ".md", fields: {} };
  assert.equal(outputPath(src), "/w/doc.pdf");
  assert.equal(outputPath({ ...src, fields: { output: "out/x.pdf" } }), "/w/out/x.pdf");
  assert.equal(outputPath(src, "/tmp/y.pdf"), "/tmp/y.pdf");
  assert.equal(outputPath(src, null, "/out"), "/out/doc.pdf");
  assert.equal(outputPath({ ...src, fields: { output: "sub/named.pdf" } }, null, "/out"), "/out/named.pdf");
});

test("typst strings escape quotes and backslashes", () => {
  assert.equal(typstString('a "b" \\c'), '"a \\"b\\" \\\\c"');
});

test("main.typ wires template, data, brand and body", () => {
  const main = renderMain({
    template: { file: "/pm/templates/letter/template.typ" },
    metaPath: "/tmp/meta.yaml",
    brandPath: "/home/brand.yaml",
    base: "/home/docs/",
    bodyPath: "/tmp/body.typ",
  });
  assert.match(main, /#import "\/pm\/templates\/letter\/template.typ": template/);
  assert.match(main, /brand: \(data: yaml\("\/home\/brand.yaml"\), base: "\/home\/"\)/);
  assert.match(main, /#include "\/tmp\/body.typ"/);
});

test("all six templates are registered with starters", () => {
  const names = listTemplates().map((t) => t.name);
  assert.deepEqual(names, ["document", "letter", "cv", "invoice", "slides", "book"]);
  for (const t of listTemplates()) assert.ok(t.starterPath.endsWith(t.source === "data" ? ".yaml" : ".md"));
  assert.throws(() => getTemplate("brochure"), /Unknown template/);
});

test("top-level lists: flow, block and single scalar", () => {
  assert.deepEqual(topLevelList("chapters: [a.md, 'b c.md']\n", "chapters"), ["a.md", "b c.md"]);
  assert.deepEqual(topLevelList("chapters:\n  - a.md\n  # note\n  - b.md\ntitle: x\n", "chapters"), ["a.md", "b.md"]);
  assert.deepEqual(topLevelList("chapters: ch-*.md # all\n", "chapters"), ["ch-*.md"]);
  assert.equal(topLevelList("title: x\n", "chapters"), null);
});

test("roman numerals", () => {
  assert.deepEqual([1, 4, 8, 9, 14, 40, 1994].map(roman), ["I", "IV", "VIII", "IX", "XIV", "XL", "MCMXCIV"]);
});
