-- lw.lua — pandoc Lua filter used by `make lw_md`, after blog.lua, to turn the
-- blog Markdown into Markdown that the LessWrong editor renders correctly.
-- LessWrong's Markdown editor (markdown-it) shows raw HTML as literal text and
-- only understands $...$ / $$...$$ maths, so this filter:
--
--   * links citations: a citation right after the name of the cited work (listed
--     in styles/lw_citation_names.txt) becomes a link on the name ("the
--     [Method X](url)"); every other citation keeps its text, linked to the
--     paper's URL or DOI (needs pandoc's -M link-citations=true); the reference
--     list itself is dropped, since the links stand in for it
--   * keeps coloured text coloured (metadata lw-colour, on unless "0"): LW's
--     Markdown can't colour text but its MathJax can, so \textcolor{c}{our
--     method} becomes $\textcolor{#RRGGBB}{\text{our method}}$
--     (\textbf/\textit when bold/italic). Not in headings: LW builds heading
--     anchors from the text, and maths has none
--   * unwraps every remaining Span (citeproc's "nocase" spans, colour when
--     lw-colour is 0), so no HTML is written
--   * keeps colour in the equations by rewriting \textcolor{name}{x} as
--     {\color{#RRGGBB}{x}} (works in MathJax 2 and 3), with the hex values read
--     from the \definecolor lines in paper_sections/0__macros.tex
--   * moves spaces at the ends of bold/italic text outside it ("** x**" isn't bold)
--   * puts each display equation on one line, so no line of a $$ block can be
--     read as Markdown (a list item, a heading, ...)
--   * writes symbol-only inline maths ($-$, $\uparrow$, $\times$, ...) as the
--     Unicode character: "$-$5.9" isn't valid maths (a closing $ can't be
--     followed by a digit) and pandoc would fix it with an HTML comment
--   * turns \paragraph headings into bold run-in text, as in the PDF, so they
--     don't crowd LessWrong's table of contents
--   * points internal links at LessWrong's heading anchors (every character
--     that isn't an ASCII letter, digit or "_" becomes "_"; repeats get 1, 2, ...)
--   * puts table captions above their tables, as in the PDF (sub-captions too),
--     and folds a multi-row table header into one header row plus a bold row
--   * keeps one image per figure: lw_figures.py points every panel of a figure
--     at the same composite PNG, so blog.lua prints it once per panel
--   * lists the appendices under the "Appendices" heading, like the PDF's
--     appendix table of contents
--   * indents grouped table rows with &emsp; where the LaTeX row starts with
--     \quad (the makefile passes it on as "LWQUAD", since pandoc drops \quad);
--     a plain em space would be trimmed from the table cell by markdown-it

local stringify = pandoc.utils.stringify

-- Colours ---------------------------------------------------------------------

local colours = {}
do
  local f = io.open("paper_sections/0__macros.tex")
  if f then
    for name, hex in f:read("a"):gmatch("\\definecolor{([%w]+)}{HTML}{(%x+)}") do
      colours[name] = "#" .. hex:upper()
    end
    f:close()
  else
    io.stderr:write("lw.lua: paper_sections/0__macros.tex not found; equation colours left as names\n")
  end
end

-- Index just past the {...} group starting at position i (s:sub(i, i) == "{").
local function group_end(s, i)
  local depth, j = 0, i
  while j <= #s do
    local c = s:sub(j, j)
    if c == "\\" then
      j = j + 2
    else
      if c == "{" then depth = depth + 1
      elseif c == "}" then
        depth = depth - 1
        if depth == 0 then return j + 1 end
      end
      j = j + 1
    end
  end
  return nil
end

-- \textcolor{name}{x} -> {\color{#RRGGBB}{x}}, innermost content handled too.
local function recolour(tex)
  local out, i = {}, 1
  while true do
    local s, e, name = tex:find("\\textcolor%s*{([^}]*)}%s*", i)
    if not s or tex:sub(e + 1, e + 1) ~= "{" then
      out[#out + 1] = tex:sub(i)
      break
    end
    local close = group_end(tex, e + 1)
    if not close then
      out[#out + 1] = tex:sub(i)
      break
    end
    local inner = recolour(tex:sub(e + 2, close - 2))
    local hex = colours[name] or name
    out[#out + 1] = tex:sub(i, s - 1) .. "{\\color{" .. hex .. "}{" .. inner .. "}}"
    i = close
  end
  return table.concat(out)
end

-- Maths -----------------------------------------------------------------------

local symbols = {
  ["-"] = "−", ["\\uparrow"] = "↑", ["\\downarrow"] = "↓", ["\\times"] = "×",
  ["\\approx"] = "≈", ["\\Delta"] = "Δ", ["\\sim"] = "∼", ["\\pm"] = "±",
}

local function fix_math(m)
  local tex = m.text:gsub("^%s+", ""):gsub("%s+$", "")
  if m.mathtype == "InlineMath" and symbols[tex] then
    return pandoc.Str(symbols[tex])
  end
  tex = recolour(tex)
  if m.mathtype == "DisplayMath" then
    tex = tex:gsub("%s*\n%s*", " ")
  end
  m.text = tex
  return m
end

-- "** Method X**" isn't bold in Markdown (the opening ** can't be followed by a
-- space), so spaces at either end of bold or italic text move outside it.
local function trim_emphasis(el)
  local c = el.content
  local lead, trail = false, false
  while #c > 0 and (c[1].t == "Space" or c[1].t == "SoftBreak") do c:remove(1); lead = true end
  while #c > 0 and (c[#c].t == "Space" or c[#c].t == "SoftBreak") do c:remove(); trail = true end
  if not lead and not trail then return nil end
  local out = pandoc.Inlines{}
  if lead then out:insert(pandoc.Space()) end
  if #c > 0 then el.content = c; out:insert(el) end
  if trail then out:insert(pandoc.Space()) end
  return out
end

-- Tables ----------------------------------------------------------------------

local function quad(s)
  local rest = s.text:match("^LWQUAD(.*)$")
  if not rest then return nil end
  local out = pandoc.Inlines{ pandoc.RawInline("markdown", "&emsp;") }
  if rest ~= "" then out:insert(pandoc.Str(rest)) end
  return out
end

local function cell_text(c) return stringify(c.contents):gsub("^%s+", ""):gsub("%s+$", "") end

local function blank_row(row)
  for _, c in ipairs(row.cells) do
    if cell_text(c) ~= "" then return false end
  end
  return true
end

-- One cell per column: a cell spanning several columns keeps its text in the
-- first and leaves the others empty (pipe tables can't span columns).
local function expand(row, ncols)
  local texts = {}
  for _, c in ipairs(row.cells) do
    texts[#texts + 1] = cell_text(c)
    for _ = 2, c.col_span do texts[#texts + 1] = "" end
  end
  for k = #texts + 1, ncols do texts[k] = "" end
  return texts
end

-- "Multi-" + "lingual" -> "Multilingual"; "Model-" + "V2-Small" keeps the hyphen.
local function join_header(a, b)
  if a == "" then return b end
  if b == "" then return a end
  if a:sub(-1) == "-" then
    if b:match("^%l") then return a:sub(1, -2) .. b end
    return a .. b
  end
  return a .. " " .. b
end

local function plain_cell(text, bold)
  local inl = pandoc.Inlines(text)
  if bold and text ~= "" then inl = pandoc.Inlines{ pandoc.Strong(inl) } end
  return pandoc.Cell(text == "" and {} or { pandoc.Plain(inl) })
end

-- pandoc reads a multi-row LaTeX header (\multicolumn, rows split over lines)
-- as an empty header with the header rows at the top of the body. The header
-- rows are the leading body rows whose first cell is empty. The first becomes
-- the header row; the rest are merged column by column into one bold row.
local function fix_table(t)
  if #t.head.rows > 0 then
    for _, r in ipairs(t.head.rows) do
      if not blank_row(r) then return nil end
    end
  end
  local body = t.bodies[1]
  if not body then return nil end
  local rows = body.body
  local ncols = #t.colspecs
  local n = 0
  while n < #rows and cell_text(rows[n + 1].cells[1]) == "" and not blank_row(rows[n + 1]) do
    n = n + 1
  end
  if n == 0 or n == #rows then return nil end
  local top = expand(rows[1], ncols)
  local head_cells = {}
  for k = 1, ncols do head_cells[k] = plain_cell(top[k], false) end
  local new_rows = pandoc.List()
  if n > 1 then
    local merged = {}
    for k = 1, ncols do merged[k] = "" end
    for r = 2, n do
      local texts = expand(rows[r], ncols)
      for k = 1, ncols do merged[k] = join_header(merged[k], texts[k]) end
    end
    local cells = {}
    for k = 1, ncols do cells[k] = plain_cell(merged[k], true) end
    new_rows:insert(pandoc.Row(cells))
  end
  for r = n + 1, #rows do new_rows:insert(rows[r]) end
  t.head = pandoc.TableHead{ pandoc.Row(head_cells) }
  body.body = new_rows
  t.bodies[1] = body
  return t
end

-- Citations -------------------------------------------------------------------

-- styles/lw_citation_names.txt: key -> list of { plain = text before the
-- citation, segs = { {from, to}, ... } character ranges of the words to link }.
local cite_names = {}
do
  local f = io.open("styles/lw_citation_names.txt")
  if f then
    for line in f:lines() do
      local key, spec = line:match("^([^#%s]%S*)\t(.-)%s*$")
      if key then
        if not spec:find("%[") then spec = "[" .. spec .. "]" end
        local plain, segs, i = {}, {}, 1
        local len = 0
        while i <= #spec do
          local a, b, name = spec:find("%[([^%]]*)%]", i)
          local pre = spec:sub(i, (a or #spec + 1) - 1)
          plain[#plain + 1] = pre; len = len + #pre
          if not a then break end
          segs[#segs + 1] = { len + 1, len + #name }
          plain[#plain + 1] = name; len = len + #name
          i = b + 1
        end
        cite_names[key] = cite_names[key] or {}
        table.insert(cite_names[key], { plain = table.concat(plain), segs = segs })
      end
    end
    f:close()
  else
    io.stderr:write("lw.lua: styles/lw_citation_names.txt not found; no citation becomes a name link\n")
  end
end

-- Each cited work's URL, else its DOI.
local function ref_urls(doc)
  local urls = {}
  for _, item in ipairs(pandoc.utils.references(doc)) do
    local url, doi = item.url or item.URL, item.doi or item.DOI
    if url then
      urls[item.id] = stringify(url)
    elseif doi then
      urls[item.id] = "https://doi.org/" .. stringify(doi)
    end
  end
  return urls
end

local function token_text(x)
  if x.t == "Space" or x.t == "SoftBreak" then return " " end
  return stringify(x)
end

-- If the inlines in out end with spec.plain and a space (the text right before
-- a citation), link spec's words to url there and return true.
local function link_name(out, spec, url)
  -- "Method X~\citep{...}": pandoc keeps the ~ as a non-breaking space at the
  -- end of the word instead of a Space.
  local last = out[#out]
  if last and last.t == "Str" and last.text:sub(-2) == "\194\160" and #last.text > 2 then
    out[#out] = pandoc.Str(last.text:sub(1, -3))
    out:insert(pandoc.Space())
    if not link_name(out, spec, url) then
      out:remove()
      out[#out] = last
      return false
    end
    return true
  end
  if #out < 2 or (out[#out].t ~= "Space" and out[#out].t ~= "SoftBreak") then return false end
  local j, acc = #out - 1, ""
  while j >= 1 and #acc < #spec.plain do
    acc = token_text(out[j]) .. acc
    j = j - 1
  end
  if acc ~= spec.plain then return false end
  local tokens = pandoc.List()
  for k = j + 1, #out - 1 do tokens:insert(out[k]) end
  for _ = j + 1, #out do out:remove() end
  local pos, k = 1, 1
  while k <= #tokens do
    local seg
    for _, s in ipairs(spec.segs) do
      if s[1] == pos then seg = s end
    end
    if seg then
      local linked = pandoc.Inlines{}
      while k <= #tokens and pos <= seg[2] do
        linked:insert(tokens[k]); pos = pos + #token_text(tokens[k]); k = k + 1
      end
      out:insert(pandoc.Link(linked, url))
    else
      out:insert(tokens[k]); pos = pos + #token_text(tokens[k]); k = k + 1
    end
  end
  return true
end

local function strip_links(inlines)
  return pandoc.Inlines(inlines):walk{ Link = function(l) return l.content end }
end

local unlinked = {}

-- Citations in one list of inlines (pandoc calls this for every list).
local function link_citations(inlines, urls)
  local out = pandoc.Inlines{}
  for _, x in ipairs(inlines) do
    if x.t ~= "Cite" then
      out:insert(x)
    else
      local c, done = x.citations, false
      local id = c[1].id
      if #c == 1 and c[1].mode == "NormalCitation" and cite_names[id] and urls[id] then
        for _, spec in ipairs(cite_names[id]) do
          if link_name(out, spec, urls[id]) then
            -- "(LREs; Hernandez et al. 2023)" keeps its prefix: "(LREs)".
            local pre = stringify(c[1].prefix):gsub("[;,]%s*$", "")
            if pre ~= "" then
              out:insert(pandoc.Space()); out:insert(pandoc.Str("(" .. pre .. ")"))
            end
            done = true
            break
          end
        end
      end
      if not done and #c == 1 and c[1].mode == "AuthorInText" and urls[id] then
        -- pandoc links only the year; link "Gurnee et al. (2026)" as a whole.
        out:insert(pandoc.Link(strip_links(x.content), urls[id]))
        done = true
      end
      if not done then
        out:extend(pandoc.Inlines(x.content):walk{ Link = function(l)
          local ref = l.target:match("^#ref%-(.+)$")
          if not ref then return nil end
          if urls[ref] then l.target = urls[ref]; return l end
          unlinked[ref] = true
          return l.content
        end })
      end
    end
  end
  return out
end

-- Colour ----------------------------------------------------------------------

local function span_colour(span)
  local name = (span.attributes.style or ""):match("color:%s*([#%w]+)")
  if not name then return nil end
  return colours[name] or (name:match("^#%x+$") and name)
end

local tex_escapes = { ["\\"] = "\\backslash ", ["{"] = "\\{", ["}"] = "\\}", ["$"] = "\\$",
  ["&"] = "\\&", ["#"] = "\\#", ["%"] = "\\%", ["_"] = "\\_", ["^"] = "\\^{}", ["~"] = "\\~{}" }

-- A coloured Span as inline maths, \textcolor{#hex}{\cmd{text}}; spaces at its
-- ends stay outside. nil if it isn't coloured or holds more than plain words.
local function colour_span(span, cmd)
  local hex = span_colour(span)
  if not hex then return nil end
  local parts = {}
  for _, x in ipairs(span.content) do
    if x.t == "Str" then parts[#parts + 1] = x.text
    elseif x.t == "Space" or x.t == "SoftBreak" then parts[#parts + 1] = " "
    else return nil end
  end
  local text = table.concat(parts)
  local lead, body, trail = text:match("^(%s*)(.-)(%s*)$")
  if body == "" then return nil end
  body = body:gsub("[\\{}$&#%%_^~]", tex_escapes)
  local out = pandoc.Inlines{}
  if lead ~= "" then out:insert(pandoc.Space()) end
  out:insert(pandoc.Math("InlineMath", "\\textcolor{" .. hex .. "}{\\" .. cmd .. "{" .. body .. "}}"))
  if trail ~= "" then out:insert(pandoc.Space()) end
  return out
end

-- Bold or italic text: its coloured words become \textbf/\textit maths (Markdown
-- bold doesn't reach into maths); if nothing else is left, the ** go.
local function colour_emphasis(cmd)
  return function(el)
    local out, plain = pandoc.Inlines{}, true
    for _, x in ipairs(el.content) do
      local m = x.t == "Span" and colour_span(x, cmd)
      if m then out:extend(m) else out:insert(x) end
      if not m and x.t ~= "Space" then plain = false end
    end
    if plain then return out, false end
    el.content = out
    return el, false
  end
end

local colour_filter = {
  traverse = "topdown",
  Header = function(h) return h, false end,
  Strong = colour_emphasis("textbf"),
  Emph = colour_emphasis("textit"),
  Span = function(s)
    local m = colour_span(s, "text")
    if m then return m, false end
  end,
}

-- Block-level fixes -----------------------------------------------------------

local function starts_with_strong(b, pattern)
  if b.t ~= "Para" or not b.content[1] or b.content[1].t ~= "Strong" then return false end
  return stringify(b.content[1]):match(pattern) ~= nil
end

local function is_table_caption(b) return starts_with_strong(b, "^Table %d+%.$") end
-- A subtable caption: "(a) ..." (blog.lua writes the letter plain).
local function is_sub_caption(b)
  if b.t ~= "Para" or not b.content[1] then return false end
  local first = b.content[1]
  return (first.t == "Str" or first.t == "Strong") and stringify(first):match("^%(%l%)$") ~= nil
end

local function image_src(b)
  if b.t == "Para" and #b.content == 1 and b.content[1].t == "Image" then
    return b.content[1].src
  end
end

-- \paragraph{Title.} -> "**Title.** First sentence ..." (run-in, as in the PDF).
local function run_in_headings(blocks, level)
  local out = pandoc.List()
  local i = 1
  while i <= #blocks do
    local b = blocks[i]
    if b.t == "Header" and b.level == level then
      local nxt = blocks[i + 1]
      if nxt and nxt.t == "Para" then
        local inl = pandoc.Inlines{ pandoc.Strong(b.content), pandoc.Space() }
        inl:extend(nxt.content)
        out:insert(pandoc.Para(inl))
        i = i + 2
      else
        out:insert(pandoc.Para{ pandoc.Strong(b.content) })
        i = i + 1
      end
    else
      out:insert(b)
      i = i + 1
    end
  end
  return out
end

-- blog.lua writes a table, then its caption; a table group writes each
-- subtable followed by its "(a) ..." caption, then the main caption. The PDF
-- has every caption above its table.
local function captions_above(blocks)
  local out = pandoc.List()
  for _, b in ipairs(blocks) do
    if is_table_caption(b) then
      local run = pandoc.List()
      while #out > 0 and (out[#out].t == "Table" or is_sub_caption(out[#out])) do
        run:insert(1, out:remove())
      end
      out:insert(b)
      local k = 1
      while k <= #run do
        if run[k].t == "Table" and run[k + 1] and is_sub_caption(run[k + 1]) then
          out:insert(run[k + 1]); out:insert(run[k]); k = k + 2
        else
          out:insert(run[k]); k = k + 1
        end
      end
    else
      out:insert(b)
    end
  end
  return out
end

-- One image per figure, with alt text "Figure N" (blog.lua's first panel is "Figure Na").
local function dedupe_images(blocks)
  local out = pandoc.List()
  for _, b in ipairs(blocks) do
    local src = image_src(b)
    if not src then
      out:insert(b)
    elseif not (#out > 0 and image_src(out[#out]) == src) then
      local alt = stringify(b.content[1].caption):gsub("^(Figure %d+)%l$", "%1")
      out:insert(pandoc.Para{ pandoc.Image(alt, src) })
    end
  end
  return out
end

-- Anchors ---------------------------------------------------------------------

-- LessWrong's heading ids (titleToAnchor in its tableOfContents.ts): every
-- character that isn't an ASCII letter, digit or "_" becomes "_" (one per
-- character, so multi-byte UTF-8 counts once); an id already used, or "top" or
-- "comments", gets 1, 2, ... appended.
local function lw_anchor(text, used)
  local parts = {}
  for _, cp in utf8.codes(text) do
    local ch = utf8.char(cp)
    parts[#parts + 1] = ch:match("^[A-Za-z0-9]$") and ch or "_"
  end
  local a = table.concat(parts)
  if used[a] then
    local k = 1
    while used[a .. k] do k = k + 1 end
    a = a .. k
  end
  used[a] = true
  return a
end

-- Driver ----------------------------------------------------------------------

function Pandoc(doc)
  local colour = doc.meta["lw-colour"] == nil or stringify(doc.meta["lw-colour"]) ~= "0"
  local urls = ref_urls(doc)
  doc = doc:walk{ Math = fix_math, Str = quad }
  doc = doc:walk{ Table = fix_table }
  doc = doc:walk{ Inlines = function(l) return link_citations(l, urls) end }
  for ref in pairs(unlinked) do
    io.stderr:write("lw.lua: no URL or DOI for " .. ref .. "; its citations aren't linked\n")
  end

  local top = 99
  for _, b in ipairs(doc.blocks) do
    if b.t == "Header" and b.level < top then top = b.level end
  end
  doc.blocks = run_in_headings(doc.blocks, top + 3)
  if colour then doc = doc:walk(colour_filter) end
  doc = doc:walk{ Span = function(s) return s.content end }
  doc = doc:walk{ Strong = trim_emphasis, Emph = trim_emphasis }
  local blocks = captions_above(doc.blocks)

  -- No reference list (blog.lua puts it under a "References" heading before the
  -- appendices): every citation links to its paper instead. It can't simply be
  -- left out with suppress-bibliography, as pandoc then doesn't link citations.
  local kept, in_refs = pandoc.List(), false
  for _, b in ipairs(blocks) do
    if b.t == "Header" then in_refs = stringify(b.content) == "References" end
    if not in_refs then kept:insert(b) end
  end
  blocks = kept
  blocks = dedupe_images(blocks)

  -- Heading anchors, in document order, keyed by heading text (blog.lua writes
  -- each section link with the heading's text).
  -- LessWrong also gives ids to paragraphs that are all bold (its table of
  -- contents lists them), so they take part in the numbering of repeats.
  local used, anchor_of, headers = { top = true, comments = true }, {}, {}
  for _, b in ipairs(blocks) do
    if b.t == "Header" then
      local text = stringify(b.content)
      local a = lw_anchor(text, used)
      if not anchor_of[text] then anchor_of[text] = a end
      headers[#headers + 1] = { level = b.level, text = text, anchor = a }
    elseif b.t == "Para" and #b.content == 1 and b.content[1].t == "Strong" then
      lw_anchor(stringify(b.content), used)
    end
  end

  -- Appendix contents, as in the PDF.
  for i, b in ipairs(blocks) do
    if b.t == "Header" and stringify(b.content) == "Appendices" then
      local items = pandoc.List()
      for _, h in ipairs(headers) do
        if h.level == b.level and h.text:match("^Appendix %u: ") then
          items:insert{ pandoc.Plain{ pandoc.Link(h.text, "#" .. h.anchor) } }
        end
      end
      if #items > 0 then blocks:insert(i + 1, pandoc.BulletList(items)) end
      break
    end
  end

  doc.blocks = blocks
  local missing = {}
  doc = doc:walk{ Link = function(l)
    if l.target:sub(1, 1) ~= "#" then return nil end
    local text = stringify(l.content)
    local a = anchor_of[text]
    if a then
      l.target = "#" .. a
    else
      missing[#missing + 1] = text
    end
    return l
  end }
  for _, text in ipairs(missing) do
    io.stderr:write("lw.lua: no heading for internal link \"" .. text .. "\"\n")
  end
  return doc
end
