import { spawnSync } from "node:child_process";
import { mkdtempSync } from "node:fs";
import { tmpdir } from "node:os";
import { join } from "node:path";

export const hasPdftotext = !spawnSync("pdftotext", ["-v"]).error;

export function tempDir() {
  return mkdtempSync(join(tmpdir(), "pressmark-test-"));
}

/** Text of a PDF (layout preserved), or null when pdftotext is unavailable. */
export function pdfText(pdf) {
  if (!hasPdftotext) return null;
  return spawnSync("pdftotext", ["-layout", pdf, "-"], { encoding: "utf8" }).stdout;
}

/** Page count from the PDF itself. */
export function pageCount(pdf, fs) {
  const raw = fs.readFileSync(pdf, "latin1");
  const m = raw.match(/\/Type\s*\/Pages[^>]*?\/Count\s+(\d+)/s);
  return m ? Number(m[1]) : null;
}

/** Collapse whitespace so assertions do not depend on layout. */
export const squash = (s) => s.replace(/\s+/g, " ");
