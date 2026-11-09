// Command-line interface. Kept dependency-free: a tiny argument parser and
// one function per command.
import { copyFileSync, existsSync, readFileSync, watch, writeFileSync } from "node:fs";
import { basename, dirname, extname, relative, resolve } from "node:path";
import { PressmarkError } from "./errors.mjs";
import { build } from "./build.mjs";
import { readSource } from "./source.mjs";
import { resolveBrand } from "./brand.mjs";
import { getTemplate, listTemplates } from "./templates.mjs";
import { probe, REQUIREMENTS } from "./tools.mjs";
import { FONTS_DIR, ROOT, TEMPLATES_DIR } from "./paths.mjs";

const VERSION = JSON.parse(readFileSync(resolve(ROOT, "package.json"), "utf8")).version;

const HELP = `pressmark ${VERSION} — Markdown and YAML to print-ready PDF

Usage
  pressmark build <file...> [--out <pdf> | --out-dir <dir>] [--keep]
  pressmark watch <file>                             rebuild on every save
  pressmark new <template> [file] [--lang en|id]     start a document from a template
  pressmark new brand [file]                         start a brand.yaml
  pressmark templates                                list templates
  pressmark check                                    check typst, pandoc and fonts

Templates read Markdown (document, letter, slides) or YAML (cv, invoice).
The template is chosen by the \`template:\` field in the file itself.

Options
  --out <pdf>      output path (single file only); default: \`output:\` field or next to the source
  --out-dir <dir>  put every PDF in this folder (keeps the file names)
  --epub           book.yaml: also build an EPUB (or set \`epub:\` in the file)
  --keep           keep the generated Typst files and print where they are
  --quiet          print errors only
  -h, --help       show this help
  -v, --version    show the version`;

function parseArgs(argv) {
  const args = { _: [], flags: {} };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === "-h" || a === "--help") args.flags.help = true;
    else if (a === "-v" || a === "--version") args.flags.version = true;
    else if (a.startsWith("--")) {
      const [k, inline] = a.slice(2).split("=", 2);
      const takesValue = ["out", "out-dir", "lang"].includes(k);
      if (takesValue) {
        const v = inline ?? argv[++i];
        if (v === undefined) throw new PressmarkError(`--${k} needs a value.`);
        args.flags[k] = v;
      } else {
        args.flags[k] = true;
      }
    } else args._.push(a);
  }
  return args;
}

const rel = (p) => relative(process.cwd(), p) || p;

function log(flags, ...msg) {
  if (!flags.quiet) console.log(...msg);
}

const isBrandFile = (f) => /^brand\.ya?ml$/i.test(basename(f));

function cmdBuild(files, flags) {
  // `pressmark build *.yaml` would also catch brand.yaml, which is not a document.
  if (files.length > 1) files = files.filter((f) => !isBrandFile(f));
  else if (files.length === 1 && isBrandFile(files[0])) {
    throw new PressmarkError(`${files[0]} is a brand profile, not a document.`, "Build a document instead; it picks up brand.yaml automatically.");
  }
  if (files.length === 0) throw new PressmarkError("Nothing to build.", "Usage: pressmark build <file...>");
  if (flags.out && files.length > 1) throw new PressmarkError("--out works with a single file only.", "Use --out-dir <folder> for several files.");
  if (flags.out && flags["out-dir"]) throw new PressmarkError("Use either --out or --out-dir, not both.");
  let failed = 0;
  for (const file of files) {
    try {
      const r = build(file, { out: flags.out, outDir: flags["out-dir"], keep: flags.keep, epub: flags.epub });
      log(flags, `✓ ${rel(r.pdf)}  (${r.template}, ${r.ms} ms)`);
      if (r.epub) log(flags, `✓ ${rel(r.epub)}`);
      if (r.workDir) log(flags, `  generated files kept in ${r.workDir}`);
    } catch (err) {
      if (!(err instanceof PressmarkError) || files.length === 1) throw err;
      failed++;
      printError(err);
    }
  }
  if (failed) process.exitCode = 1;
}

function cmdWatch(files, flags) {
  if (files.length !== 1) throw new PressmarkError("watch takes exactly one file.");
  const source = readSource(files[0]);
  const brand = resolveBrand(source);
  const once = () => {
    try {
      const r = build(files[0], { out: flags.out, outDir: flags["out-dir"] });
      console.log(`${new Date().toLocaleTimeString()}  ✓ ${rel(r.pdf)}  (${r.ms} ms)`);
      return r.pdf;
    } catch (err) {
      printError(err);
      return null;
    }
  };
  const pdf = once();
  const outName = pdf ? basename(pdf) : null;
  let timer = null;
  const trigger = (_event, name) => {
    if (name && (name === outName || name.endsWith(".pdf") || name.startsWith("."))) return;
    clearTimeout(timer);
    timer = setTimeout(once, 150);
  };
  // Watch folders, not files: editors often save by replacing the file.
  const dirs = new Set([source.dir]);
  if (brand) dirs.add(dirname(brand) + "/");
  for (const d of dirs) watch(d, trigger);
  console.log(`watching ${rel(source.path)}${brand ? ` and ${rel(brand)}` : ""}  (Ctrl+C to stop)`);
}

function cmdNew(positional, flags) {
  const [name, target] = positional;
  if (!name) throw new PressmarkError("Which template?", `Usage: pressmark new <template> [file]\nTemplates: ${listTemplates().map((t) => t.name).join(", ")}, brand`);
  let from, to;
  if (name === "brand") {
    from = resolve(TEMPLATES_DIR, "_shared", "brand.starter.yaml");
    to = resolve(target || "brand.yaml");
  } else {
    const t = getTemplate(name);
    from = t.starterPath;
    to = resolve(target || `${t.name}${extname(from)}`);
    if (extname(to) === "") to += extname(from);
  }
  if (existsSync(to) && !flags.force) {
    throw new PressmarkError(`${rel(to)} already exists.`, "Pass --force to overwrite.");
  }
  copyFileSync(from, to);
  if (flags.lang) {
    const text = readFileSync(to, "utf8").replace(/^lang:.*$/m, `lang: ${flags.lang}`);
    writeFileSync(to, text);
  }
  log(flags, `✓ created ${rel(to)}`);
  if (name !== "brand") log(flags, `  next: pressmark build ${rel(to)}`);
}

function cmdTemplates() {
  const all = listTemplates();
  const width = Math.max(...all.map((t) => t.name.length));
  for (const t of all) {
    console.log(`${t.name.padEnd(width)}  ${t.source === "data" ? "yaml" : "md  "}  ${t.description}`);
  }
}

function cmdCheck() {
  let ok = true;
  for (const tool of Object.keys(REQUIREMENTS)) {
    const p = probe(tool);
    ok &&= p.ok;
    console.log(`${p.ok ? "✓" : "✗"} ${tool.padEnd(7)} ${p.version || "-"}  ${p.ok ? "" : p.message + " — " + REQUIREMENTS[tool].install}`);
  }
  console.log(`✓ fonts   ${rel(FONTS_DIR)}`);
  if (!ok) process.exitCode = 1;
}

function printError(err) {
  if (err instanceof PressmarkError) {
    console.error(`✗ ${err.message}`);
    if (err.hint) console.error(err.hint.split("\n").map((l) => "  " + l).join("\n"));
  } else {
    console.error(err);
  }
}

export function main(argv) {
  try {
    const args = parseArgs(argv);
    if (args.flags.version) return console.log(VERSION);
    const [cmd, ...rest] = args._;
    if (!cmd || args.flags.help) return console.log(HELP);
    switch (cmd) {
      case "build": return cmdBuild(rest, args.flags);
      case "watch": return cmdWatch(rest, args.flags);
      case "new": return cmdNew(rest, args.flags);
      case "templates": return cmdTemplates();
      case "check": return cmdCheck();
      default:
        throw new PressmarkError(`Unknown command "${cmd}".`, "Run `pressmark --help` for the list of commands.");
    }
  } catch (err) {
    printError(err);
    process.exitCode = 1;
  }
}
