// Locations inside the pressmark package.
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";

export const ROOT = join(dirname(fileURLToPath(import.meta.url)), "..");
export const TEMPLATES_DIR = join(ROOT, "templates");
export const FONTS_DIR = join(ROOT, "assets", "fonts");
export const FILTER = join(ROOT, "filters", "pressmark.lua");
