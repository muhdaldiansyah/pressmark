-- pressmark — pandoc Lua filter (Markdown → Typst body)
--
-- Metadata passed in by the CLI:
--   pressmark-base  absolute directory of the source file (with trailing /)
--   pressmark-mode  "slides" to split the body into slides, "book" for chapters
--
-- Markdown conventions handled here:
--   ::: note | tip | warning | important     → #callout(kind: ...)[...]
--   ::: appendix                             → #appendix[...]
--   :::: columns  + ::: column               → #cols([...], [...])
--   ::: stat                                 → #stat[first block][rest]
--   ::: notes                                → removed (speaker notes)
--   <!-- pagebreak -->  or  \newpage         → #pagebreak()
--   relative image paths                     → absolute (Typst root is /)
--   **Label** paragraph before a table/code  → kept on the same page
--   slides: # = section slide, ## = slide, --- = untitled slide
--   book: the first paragraph is wrapped in #opener[...]

local base = ""
local mode = ""

local function raw(s) return pandoc.RawBlock("typst", s) end

local function typst_string(s)
  return '"' .. s:gsub("\\", "\\\\"):gsub('"', '\\"') .. '"'
end

local CALLOUTS = { note = true, tip = true, warning = true, important = true, caution = true }

local function has_class(el, name)
  for _, c in ipairs(el.classes) do if c == name then return true end end
  return false
end

local function wrap(open, blocks, close)
  local out = { raw(open) }
  for _, b in ipairs(blocks) do table.insert(out, b) end
  table.insert(out, raw(close))
  return out
end

function Meta(meta)
  if meta["pressmark-base"] then base = pandoc.utils.stringify(meta["pressmark-base"]) end
  if meta["pressmark-mode"] then mode = pandoc.utils.stringify(meta["pressmark-mode"]) end
end

function Image(img)
  local src = img.src
  if base ~= "" and not src:match("^/") and not src:match("^%a[%w+.-]*:") then
    img.src = base .. src
  end
  return img
end

function RawBlock(el)
  if el.format == "html" and el.text:match("^<!%-%-%s*pagebreak%s*%-%->$") then
    return raw("#pagebreak()")
  end
  if (el.format == "tex" or el.format == "latex") and el.text:match("^\\(%a+)$") then
    local cmd = el.text:match("^\\(%a+)$")
    if cmd == "newpage" or cmd == "pagebreak" or cmd == "clearpage" then
      return raw("#pagebreak()")
    end
  end
end

function Div(div)
  for _, c in ipairs(div.classes) do
    if CALLOUTS[c] then
      local title = div.attributes["title"]
      local args = 'kind: "' .. c .. '"'
      if title then args = args .. ", title: " .. typst_string(title) end
      return wrap("#callout(" .. args .. ")[", div.content, "]")
    end
  end
  if has_class(div, "notes") then return {} end
  if has_class(div, "appendix") then return wrap("#appendix[", div.content, "]") end
  if has_class(div, "columns") then
    local out = { raw("#cols(") }
    for _, child in ipairs(div.content) do
      if child.t == "Div" then
        table.insert(out, raw("["))
        for _, b in ipairs(child.content) do table.insert(out, b) end
        table.insert(out, raw("],"))
      end
    end
    table.insert(out, raw(")"))
    return out
  end
  if has_class(div, "stat") then
    local blocks = div.content
    if #blocks == 0 then return {} end
    local out = { raw("#stat["), blocks[1], raw("][") }
    for i = 2, #blocks do table.insert(out, blocks[i]) end
    table.insert(out, raw("]"))
    return out
  end
end

-- ---------------------------------------------------------------- slides

local function slide_open(kind, classes)
  local list = {}
  for _, c in ipairs(classes or {}) do table.insert(list, typst_string(c)) end
  local cls = "(" .. table.concat(list, ", ") .. (#list == 1 and ",)" or ")")
  return raw('#slide(kind: "' .. kind .. '", classes: ' .. cls .. ")[")
end

local function split_slides(blocks)
  local out = {}
  local open = false
  local function close()
    if open then table.insert(out, raw("]")) end
    open = false
  end
  for _, b in ipairs(blocks) do
    if b.t == "Header" and b.level <= 2 then
      close()
      table.insert(out, slide_open(b.level == 1 and "section" or "content", b.classes))
      open = true
      table.insert(out, b)
    elseif b.t == "HorizontalRule" then
      close()
      table.insert(out, slide_open("content", {}))
      open = true
    else
      if not open then
        table.insert(out, slide_open("content", {}))
        open = true
      end
      table.insert(out, b)
    end
  end
  close()
  return out
end

-- ---------------------------------------------------------------- labels

-- A paragraph that is only bold text ("**Gambar 7 — …**") directly before a
-- table, code block or figure is its label: keep the two on the same page.
local LABELLED = { Table = true, CodeBlock = true, Figure = true }

local function is_label(b)
  return b.t == "Para" and #b.content >= 1 and b.content[1].t == "Strong"
    and (#b.content == 1 or (b.content[1].t == "Strong" and pandoc.utils.stringify(b.content[1]):match("^%a+%s*%d")))
end

local function stick_labels(blocks)
  local out = {}
  local i = 1
  while i <= #blocks do
    local b, nxt = blocks[i], blocks[i + 1]
    if nxt and LABELLED[nxt.t] and is_label(b) then
      table.insert(out, raw("#block(sticky: true)["))
      table.insert(out, b)
      table.insert(out, raw("]"))
    else
      table.insert(out, b)
    end
    i = i + 1
  end
  return out
end

-- ---------------------------------------------------------------- book

-- The chapter's first paragraph gets the opener (drop cap, small caps).
local function mark_opener(blocks)
  for i, b in ipairs(blocks) do
    if b.t == "Para" then
      table.insert(blocks, i + 1, raw("]"))
      table.insert(blocks, i, raw("#opener["))
      return blocks
    end
    if b.t == "Header" then return blocks end
  end
  return blocks
end

function Pandoc(doc)
  doc.blocks = stick_labels(doc.blocks)
  if mode == "slides" then
    doc.blocks = split_slides(doc.blocks)
  elseif mode == "book" then
    doc.blocks = mark_opener(doc.blocks)
  end
  return doc
end

return {
  { Meta = Meta },
  { Image = Image, RawBlock = RawBlock, Div = Div },
  { Pandoc = Pandoc },
}
