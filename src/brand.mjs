// Find the brand file for a document: an explicit `brand:` field, otherwise
// the nearest brand.yaml in the document's folder or any parent folder.
import { existsSync, readFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { PressmarkError } from "./errors.mjs";
import { topLevelFields } from "./source.mjs";

const NAMES = ["brand.yaml", "brand.yml"];

export function findBrandUpwards(startDir) {
  let dir = resolve(startDir);
  for (;;) {
    for (const name of NAMES) {
      const p = join(dir, name);
      if (existsSync(p)) return p;
    }
    const parent = dirname(dir);
    if (parent === dir) return null;
    dir = parent;
  }
}

/** Brand file path for a source, or null for none. */
export function resolveBrand(source) {
  const field = source.fields.brand;
  if (field === "false" || field === "none" || field === "null") return null;
  if (field) {
    const p = resolve(source.dir, field);
    if (!existsSync(p)) {
      throw new PressmarkError(`Brand file not found: ${field}`, `Looked for ${p}`);
    }
    return p;
  }
  return findBrandUpwards(source.dir);
}

/**
 * Check that image files named by top-level fields exist, so a missing logo
 * gives a clear message instead of a Typst error. `keys` are field names.
 */
export function checkFiles(yamlPath, yamlText, keys) {
  const fields = topLevelFields(yamlText ?? readFileSync(yamlPath, "utf8"));
  const dir = dirname(yamlPath);
  for (const key of keys) {
    const v = fields[key];
    if (v && !/^[a-z]+:\/\//i.test(v) && !existsSync(resolve(dir, v))) {
      throw new PressmarkError(
        `${key} file not found: ${v}`,
        `${yamlPath} says \`${key}: ${v}\`, looked for ${resolve(dir, v)}`,
      );
    }
  }
}
