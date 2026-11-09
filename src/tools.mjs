// External tools: typst (required) and pandoc (for Markdown sources).
import { spawnSync } from "node:child_process";
import { PressmarkError } from "./errors.mjs";

export const REQUIREMENTS = {
  typst: { min: [0, 13, 0], install: "brew install typst  (or see https://typst.app)" },
  pandoc: { min: [3, 1, 2], install: "brew install pandoc  (or see https://pandoc.org/installing.html)" },
};

function parseVersion(text) {
  const m = text.match(/(\d+)\.(\d+)(?:\.(\d+))?/);
  return m ? [Number(m[1]), Number(m[2]), Number(m[3] || 0)] : null;
}

function atLeast(v, min) {
  for (let i = 0; i < 3; i++) {
    if (v[i] !== min[i]) return v[i] > min[i];
  }
  return true;
}

/** { ok, version, message } for a tool. */
export function probe(tool) {
  const res = spawnSync(tool, ["--version"], { encoding: "utf8" });
  if (res.error) return { ok: false, version: null, message: "not found" };
  const version = parseVersion(res.stdout || "");
  if (!version) return { ok: false, version: null, message: "could not read version" };
  const ok = atLeast(version, REQUIREMENTS[tool].min);
  return { ok, version: version.join("."), message: ok ? "ok" : `needs ${REQUIREMENTS[tool].min.join(".")} or newer` };
}

export function requireTool(tool) {
  const p = probe(tool);
  if (!p.ok) {
    throw new PressmarkError(
      `${tool} ${p.version ? p.version + " is too old" : "is not installed"} (${p.message}).`,
      `Install: ${REQUIREMENTS[tool].install}`,
    );
  }
}

export function run(cmd, args, opts = {}) {
  return spawnSync(cmd, args, { encoding: "utf8", maxBuffer: 64 * 1024 * 1024, ...opts });
}
