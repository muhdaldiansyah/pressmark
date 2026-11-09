// Read a source document: a Markdown file with YAML front matter, or a YAML
// data file. Only a few top-level scalars are read here (template, brand,
// output, lang); the full YAML is parsed by Typst itself, so pressmark needs
// no YAML library.
import { readFileSync } from "node:fs";
import { dirname, extname, resolve } from "node:path";
import { PressmarkError } from "./errors.mjs";

const MARKDOWN = new Set([".md", ".markdown"]);
const DATA = new Set([".yaml", ".yml"]);
const FRONT_MATTER = /^﻿?---[ \t]*\r?\n([\s\S]*?)\r?\n(?:---|\.\.\.)[ \t]*(?:\r?\n|$)/;

/** Value of a top-level `key: value` line, unquoted, without trailing comment. */
function scalar(raw) {
  let v = raw.trim();
  if (v.startsWith('"') || v.startsWith("'")) {
    const q = v[0];
    const end = v.indexOf(q, 1);
    return end > 0 ? v.slice(1, end) : v.slice(1);
  }
  v = v.replace(/\s+#.*$/, "").trim();
  return v === "" ? null : v;
}

/** Top-level scalar fields of a YAML document (no nesting, no lists). */
export function topLevelFields(yaml) {
  const fields = {};
  for (const line of yaml.split(/\r?\n/)) {
    const m = line.match(/^([A-Za-z][\w-]*):(?:[ \t]+(.*))?$/);
    if (m && m[2] !== undefined) {
      const v = scalar(m[2]);
      if (v !== null && !v.startsWith("|") && !v.startsWith(">")) fields[m[1]] = v;
    }
  }
  return fields;
}

/** Split a Markdown file into front matter (YAML text) and body. */
export function splitFrontMatter(text) {
  const m = text.match(FRONT_MATTER);
  if (!m) return { front: "", body: text };
  return { front: m[1], body: text.slice(m[0].length) };
}

export function readSource(file) {
  const path = resolve(file);
  let text;
  try {
    text = readFileSync(path, "utf8");
  } catch (err) {
    if (err.code === "ENOENT") throw new PressmarkError(`File not found: ${file}`);
    throw err;
  }
  const ext = extname(path).toLowerCase();
  let kind = null;
  if (MARKDOWN.has(ext)) kind = "markdown";
  else if (DATA.has(ext)) kind = "data";
  else {
    throw new PressmarkError(
      `Unsupported file type "${ext || "(none)"}": ${file}`,
      "Use a .md file (document, letter, slides) or a .yaml file (cv, invoice).",
    );
  }
  const { front, body } = kind === "markdown" ? splitFrontMatter(text) : { front: text, body: "" };
  return { path, dir: dirname(path) + "/", ext, kind, front, body, fields: topLevelFields(front) };
}
