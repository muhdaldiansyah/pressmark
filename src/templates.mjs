// Template registry: every folder in templates/ with a manifest.json.
import { existsSync, readdirSync, readFileSync } from "node:fs";
import { join } from "node:path";
import { TEMPLATES_DIR } from "./paths.mjs";
import { PressmarkError } from "./errors.mjs";

export function listTemplates() {
  return readdirSync(TEMPLATES_DIR, { withFileTypes: true })
    .filter((e) => e.isDirectory() && !e.name.startsWith("_"))
    .map((e) => join(TEMPLATES_DIR, e.name, "manifest.json"))
    .filter((p) => existsSync(p))
    .map((p) => loadManifest(p))
    .sort((a, b) => a.order - b.order || a.name.localeCompare(b.name));
}

function loadManifest(path) {
  const m = JSON.parse(readFileSync(path, "utf8"));
  const dir = join(path, "..");
  return {
    order: 99,
    mode: "",
    ...m,
    dir,
    file: join(dir, "template.typ"),
    starterPath: join(dir, m.starter),
  };
}

export function getTemplate(name) {
  const all = listTemplates();
  const found = all.find((t) => t.name === name || (t.aliases || []).includes(name));
  if (!found) {
    throw new PressmarkError(
      `Unknown template "${name}".`,
      `Available: ${all.map((t) => t.name).join(", ")}`,
    );
  }
  return found;
}
