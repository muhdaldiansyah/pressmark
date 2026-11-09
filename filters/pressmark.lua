-- pressmark — pandoc Lua filter (Markdown → Typst body)
--
-- Metadata passed in by the CLI:
--   pressmark-base  absolute directory of the source file (with trailing /)
--   pressmark-mode  "slides" to split the body into slides
--
-- Markdown conventions handled here:
--   ::: note | tip | warning | important     → #callout(kind: ...)[...]
--   ::: appendix                             → #appendix[...]
--   :::: columns  + ::: column               → #cols([...], [...])
--   ::: stat                                 → #stat[first block][rest]
--   ::: notes                                → removed (speaker notes)
--   <!-- pagebreak -->  or  \newpage         → #pagebreak()
--   relative image paths                     → absolute (Typst root is /)
--   slides: # = section slide, ## = slide, --- = untitled slide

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

function Pandoc(doc)
  if mode == "slides" then
    doc.blocks = split_slides(doc.blocks)
  end
  return doc
end

return {
  { Meta = Meta },
  { Image = Image, RawBlock = RawBlock, Div = Div },
  { Pandoc = Pandoc },
}
