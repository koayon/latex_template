-- blog.lua — pandoc Lua filter used by `make md` to turn the LaTeX paper into
-- blog-friendly Markdown. It runs after --citeproc. What it does:
--
--   * numbers figures and tables in document order and renders their captions
--     as plain paragraphs ("**Figure 3.** ...") below the image / table, keeping
--     every image in a figure (stacked images, shared legends); subtables are
--     numbered "Table 2a" and \ContinuedFloat figures print "(continued)" (both
--     need the rewrites in the makefile's md target)
--   * numbers labelled display equations with \tag{N} (pandoc otherwise leaves
--     the raw \label{...} inside the math) and strips the label
--   * resolves \Cref / \cref / \ref into "Figure 3", "Table 1", "Equation (2)",
--     or a link to the section using its title ("[Results](#results)"); several
--     at once read "Figures 1 and 2" or, for three or more in a row, "Figures 5
--     to 7", as cleveref prints them
--   * prefixes appendix sections with "Appendix A: ", "Appendix B: ", ...
--     (everything after the "Appendices" heading)
--   * moves the citeproc bibliography to just before the appendices under a
--     "References" heading (matching the LaTeX order)
--   * unwraps <div> wrappers and strips heading ids, so the output is plain
--     Markdown with no raw HTML
--   * turns a paragraph made only of dashes (used as a separator in the
--     abstract) into a horizontal rule
--   * joins multi-line author blocks with commas for the byline
--   * moves the TLDR paragraph into metadata so it prints above the abstract

local stringify = pandoc.utils.stringify

local labels = {}         -- label -> { kind = "fig" | "tab" | "eq" | "sec", num, text, anchor }
local header_prefix = {}  -- header id -> "Appendix A: " etc.
local fig_n, tab_n, eq_n = 0, 0, 0
local section_level = 99  -- heading level used by \section (after any shift)
local subequation_tags = false  -- metadata subequation-tags: number align rows 2a, 2b, ...

-- GitHub-style auto identifier for a heading, so section links resolve.
local function slug(s)
  s = s:lower()
  s = s:gsub("[^%w%s%-_]", "")
  s = s:gsub("%s+", "-")
  return s
end

local function is_dash_rule(s)
  if s == "" then return false end
  s = s:gsub("%-", "")
  s = s:gsub("—", "")
  s = s:gsub("–", "")
  return s == ""
end

-- Pass 1a: pandoc wraps a labelled table in a Div carrying the label; move the
-- label onto the table itself so it can be numbered like a figure.
local function unwrap_table_div(d)
  if d.identifier ~= "" and #d.content == 1 and d.content[1].t == "Table" then
    local t = d.content[1]
    t.identifier = d.identifier
    return t
  end
end

-- Pass 1b: collect numbers and heading info in document order.
local in_appendix, appendix_level, app_n = false, nil, 0

-- Subfigures are nested Figures: they share the parent's number and get a
-- letter ("4a"), like LaTeX's subcaption. Needs a top-down walk so the parent
-- is seen before its subfigures.
-- A continued figure carries on from the last panel of the figure before it.
local panel_n = 0
local function number_panels(fig, kind, n)
  for _, b in ipairs(fig.content) do
    if b.t == "Figure" then
      panel_n = panel_n + 1
      local letter = string.char(96 + panel_n)
      if b.identifier == "" then b.identifier = fig.identifier .. "-" .. letter end
      labels[b.identifier] = { kind = kind, num = n .. letter, sub = letter }
    end
  end
end

local function collect_figure(fig)
  if labels[fig.identifier] and labels[fig.identifier].sub then return nil end
  -- \ContinuedFloat arrives as \label{fig:continued-N} (rewritten in the
  -- makefile, since pandoc drops it): the figure keeps the previous number.
  -- Its own label, if it has one, comes after an "@".
  local own = fig.identifier:match("^fig:continued%-%d+@?(.*)$")
  if own then
    labels[fig.identifier] = { kind = "fig", num = fig_n, continued = true }
    if own ~= "" then labels[own] = { kind = "fig", num = fig_n } end
    number_panels(fig, "fig", fig_n)
    return fig
  end
  -- A table made of subtables arrives as a figure of subfigures (rewritten in
  -- the makefile, since pandoc loses subtable captions); its label starts "tab:".
  local kind = fig.identifier:match("^tab:") and "tab" or "fig"
  local n
  if kind == "tab" then
    tab_n = tab_n + 1; n = tab_n
  else
    fig_n = fig_n + 1; n = fig_n
  end
  if fig.identifier == "" then fig.identifier = "fig:auto-" .. fig_n end
  labels[fig.identifier] = { kind = kind, num = n }
  panel_n = 0
  number_panels(fig, kind, n)
  -- Don't descend into a table group, so collect_table doesn't number its parts.
  if kind == "tab" then return fig, false end
  return fig
end

local function collect_table(t)
  tab_n = tab_n + 1
  if t.identifier == "" then t.identifier = "tab:auto-" .. tab_n end
  labels[t.identifier] = { kind = "tab", num = tab_n }
  return t
end

-- Labelled display equations: pull the \label out of the TeX, number the
-- equation and show the number with \tag{N} (supported by MathJax and KaTeX).
-- With subequation_tags, a subequations block (its \label before an align, then
-- one \label per row) keeps the PDF's numbering: the block is N and each row is
-- tagged Na, Nb, ... (a row with \nonumber or \notag gets no tag, as in LaTeX).
-- Returns the new TeX, or nil if m isn't such a block.
local function tag_subequations(tex, n)
  local before, env, body = tex:match("^(.-)\\begin{(align%*?)}(.*)\\end{align%*?}%s*$")
  if not before or env == "align*" or not before:match("\\label") then return nil end
  for label in before:gmatch("\\label%s*{([^}]*)}") do
    labels[label] = { kind = "eq", num = n }
  end
  local rows, k = {}, 0
  for row in (body .. "\\\\"):gmatch("(.-)\\\\") do
    if row:match("%S") then
      if row:match("\\nonumber") or row:match("\\notag") then
        rows[#rows + 1] = row
      else
        k = k + 1
        local tag = n .. string.char(96 + k)
        local labelled = false
        row = row:gsub("\\label%s*{([^}]*)}", function(label)
          labels[label] = { kind = "eq", num = tag }
          labelled = true
          return "\\tag{" .. tag .. "}"
        end)
        if not labelled then row = row .. " \\tag{" .. tag .. "}" end
        rows[#rows + 1] = row
      end
    end
  end
  return "\\begin{align}" .. table.concat(rows, "\\\\") .. "\n\\end{align}"
end

local function collect_math(m)
  if m.mathtype ~= "DisplayMath" then return nil end
  local found = {}
  local tex = m.text:gsub("\\label%s*{([^}]*)}", function(label)
    table.insert(found, label)
    return ""
  end)
  if #found == 0 then return nil end
  eq_n = eq_n + 1
  if subequation_tags then
    local tagged = tag_subequations(m.text, eq_n)
    if tagged then
      m.text = tagged:gsub("\n[ \t]*\n", "\n")
      return m
    end
  end
  -- A subequations block also labels its lines (2a, 2b, ...); the Markdown shows
  -- a single \tag for the block, so those labels all refer to it.
  for _, label in ipairs(found) do
    labels[label] = { kind = "eq", num = eq_n }
  end
  tex = tex:gsub("^%s+", ""):gsub("%s+$", "")
  -- A removed \label can leave a whitespace-only line, which ends a $$ block in
  -- Markdown; drop such lines.
  tex = tex:gsub("\n[ \t]*\n", "\n"):gsub("\n[ \t]*\n", "\n")
  -- align is a top-level environment and is invalid inside $$ (LaTeX errors,
  -- and the \tag must sit outside it); aligned is its in-math equivalent.
  tex = tex:gsub("\\begin{align%*?}", "\\begin{aligned}"):gsub("\\end{align%*?}", "\\end{aligned}")
  m.text = tex .. " \\tag{" .. eq_n .. "}"
  return m
end

local function collect_header(h)
  if h.level < section_level then section_level = h.level end
  local text = stringify(h.content)
  local prefix = ""
  if text == "Appendices" then
    in_appendix, appendix_level, app_n = true, h.level, 0
  elseif in_appendix and h.level == appendix_level then
    app_n = app_n + 1
    prefix = "Appendix " .. string.char(64 + app_n) .. ": "
    header_prefix[h.identifier] = prefix
  end
  if h.identifier ~= "" then
    labels[h.identifier] = { kind = "sec", text = prefix .. text, anchor = slug(prefix .. text) }
  end
end

-- Pass 2 helpers ------------------------------------------------------------

local function caption_para(kind, num, caption_blocks)
  local cap = pandoc.List{ pandoc.Strong{ pandoc.Str(kind .. " " .. num .. ".") } }
  local inl = pandoc.utils.blocks_to_inlines(caption_blocks)
  if #inl > 0 then
    cap:insert(pandoc.Space())
    cap:extend(inl)
  end
  return pandoc.Para(cap)
end

local function ref_inlines(label)
  -- \subref{x} arrives as \ref{subref:x} (rewritten in the makefile, since
  -- pandoc drops \subref) and renders as the bare subfigure letter.
  local sub = label:match("^subref:(.*)$")
  if sub then
    local S = labels[sub]
    return pandoc.List{ pandoc.Str(S and S.sub or ("??" .. sub)) }
  end
  local L = labels[label]
  if not L then return pandoc.List{ pandoc.Str("[??" .. label .. "]") } end
  if L.kind == "fig" then return pandoc.List{ pandoc.Str("Figure " .. L.num) } end
  if L.kind == "tab" then return pandoc.List{ pandoc.Str("Table " .. L.num) } end
  if L.kind == "eq" then return pandoc.List{ pandoc.Str("Equation (" .. L.num .. ")") } end
  return pandoc.List{ pandoc.Link(L.text, "#" .. L.anchor) }
end

-- "A", "A and B", "A, B and C"
local function join_refs(parts)
  local out = pandoc.List()
  for i, part in ipairs(parts) do
    if i > 1 and i == #parts then
      out:insert(pandoc.Space()); out:insert(pandoc.Str("and")); out:insert(pandoc.Space())
    elseif i > 1 then
      out:insert(pandoc.Str(",")); out:insert(pandoc.Space())
    end
    out:extend(part)
  end
  return out
end

local pass2 = {
  Link = function(l)
    local ref = l.attributes["reference"]
    if not ref then return nil end
    local names = {}
    for label in ref:gmatch("[^,%s]+") do names[#names + 1] = label end
    -- Several figures (or tables) at once: "Figures 1 and 3", "Figures 5 to 7".
    local kind = labels[names[1]] and labels[names[1]].kind
    local uniform = #names > 1 and (kind == "fig" or kind == "tab" or kind == "eq")
    for _, n in ipairs(names) do
      if not labels[n] or labels[n].kind ~= kind then uniform = false end
    end
    if uniform then
      local nums = {}
      for _, n in ipairs(names) do nums[#nums + 1] = tostring(labels[n].num) end
      -- cleveref sorts the numbers and writes a run of three or more as "5 to 7".
      local all_int = true
      for _, v in ipairs(nums) do if not v:match("^%d+$") then all_int = false end end
      local items = {}
      local fmt = kind == "eq" and function(v) return "(" .. v .. ")" end or function(v) return v end
      if all_int then
        table.sort(nums, function(a, b) return tonumber(a) < tonumber(b) end)
        local i = 1
        while i <= #nums do
          local j = i
          while j < #nums and tonumber(nums[j + 1]) == tonumber(nums[j]) + 1 do j = j + 1 end
          if j - i >= 2 then
            items[#items + 1] = fmt(nums[i]) .. " to " .. fmt(nums[j])
          else
            for k = i, j do items[#items + 1] = fmt(nums[k]) end
          end
          i = j + 1
        end
      else
        for _, v in ipairs(nums) do items[#items + 1] = fmt(v) end
      end
      local parts = {}
      for _, v in ipairs(items) do parts[#parts + 1] = pandoc.Inlines(v) end
      local plural = { fig = "Figures", tab = "Tables", eq = "Equations" }
      local out = pandoc.List{ pandoc.Str(plural[kind]), pandoc.Space() }
      out:extend(join_refs(parts))
      return out
    end
    local parts = {}
    for _, n in ipairs(names) do parts[#parts + 1] = ref_inlines(n) end
    return join_refs(parts)
  end,

  Figure = function(fig)
    local L = labels[fig.identifier]
    -- Subfigures are rendered by their parent (the walk is bottom-up).
    if L.sub then return nil end
    local num = L.num
    local out = pandoc.List()
    local sub_caps = pandoc.List()
    -- Every image in the figure, in order: several stacked images, or a shared
    -- legend sitting outside the subfigures.
    local function add_images(blocks, alt)
      pandoc.walk_block(pandoc.Div(blocks), { Image = function(im)
        out:insert(pandoc.Para{ pandoc.Image(alt, im.src) })
      end })
    end
    for _, b in ipairs(fig.content) do
      if b.t == "Figure" then
        local S = labels[b.identifier]
        local inl = pandoc.utils.blocks_to_inlines(b.caption.long)
        -- A subtable's "(a)" is plain, as subcaption prints it; a subfigure's joins
        -- the main caption, where the paper writes the letters in bold.
        local letter = pandoc.Str("(" .. S.sub .. ")")
        local sub_cap = pandoc.List{ L.kind == "tab" and letter or pandoc.Strong{ letter } }
        if stringify(inl):match("%S") then
          sub_cap:insert(pandoc.Space())
          sub_cap:extend(inl)
        end
        if L.kind == "tab" then
          -- A subtable: the table, with its "(a) ..." caption right below it.
          for _, x in ipairs(b.content) do
            if x.t == "Table" then out:insert(x) end
          end
          out:insert(pandoc.Para(sub_cap))
        else
          add_images(b.content, "Figure " .. S.num)
          if stringify(inl):match("%S") then
            sub_caps:insert(pandoc.Space())
            sub_caps:extend(sub_cap)
          end
        end
      elseif L.kind == "fig" then
        add_images({ b }, "Figure " .. num)
      end
    end
    local kind = L.kind == "tab" and "Table" or "Figure"
    local cap = caption_para(kind, L.continued and (num .. " (continued)") or num, fig.caption.long)
    cap.content:extend(sub_caps)
    out:insert(cap)
    return out
  end,

  Table = function(t)
    -- A subtable's Table has no label; its table group renders it.
    if not labels[t.identifier] then return nil end
    local num = labels[t.identifier].num
    local cap = caption_para("Table", num, t.caption.long)
    t.caption.long = pandoc.Blocks({})
    t.caption.short = nil
    t.identifier = ""
    return { t, cap }
  end,

  Header = function(h)
    local prefix = header_prefix[h.identifier]
    if prefix then
      h.content = pandoc.List{ pandoc.Str(prefix) } .. h.content
    end
    h.identifier = ""
    h.classes = {}
    return h
  end,

  Div = function(d) return d.content end,

  Para = function(p)
    if is_dash_rule(stringify(p)) then return pandoc.HorizontalRule() end
  end,
}

-- Metadata: byline and abstract -----------------------------------------------

local function fix_meta(meta)
  if meta.author then
    local authors = pandoc.List()
    for _, a in ipairs(meta.author) do
      local inl = pandoc.List()
      for _, x in ipairs(a) do
        if x.t == "LineBreak" then
          inl:insert(pandoc.Str(",")); inl:insert(pandoc.Space())
        else
          inl:insert(x)
        end
      end
      while #inl > 0 and (inl[#inl].t == "Space" or (inl[#inl].t == "Str" and inl[#inl].text == ",")) do
        inl:remove(#inl)
      end
      authors:insert(pandoc.MetaInlines(inl))
    end
    meta.author = pandoc.MetaList(authors)
  end
  if meta.abstract then
    meta.abstract = pandoc.MetaBlocks(pandoc.walk_block(pandoc.Div(meta.abstract), { Para = pass2.Para }).content)
  end
  return meta
end

-- Driver ----------------------------------------------------------------------

function Pandoc(doc)
  subequation_tags = doc.meta["subequation-tags"] ~= nil and stringify(doc.meta["subequation-tags"]) ~= "false"
  doc = doc:walk{ Div = unwrap_table_div }
  doc = doc:walk{ traverse = "topdown", Figure = collect_figure, Table = collect_table, Header = collect_header, Math = collect_math }

  -- Pull the citeproc bibliography out and re-insert it before the appendices.
  local refs
  doc = doc:walk{ Div = function(d)
    if d.identifier == "refs" then refs = d.content; return {} end
  end }
  if refs and #refs > 0 then
    local insert_at = #doc.blocks + 1
    for i, b in ipairs(doc.blocks) do
      if b.t == "Header" and stringify(b.content) == "Appendices" then insert_at = i; break end
    end
    local level = section_level < 99 and section_level or 1
    doc.blocks:insert(insert_at, pandoc.Header(level, "References"))
    for j, b in ipairs(refs) do doc.blocks:insert(insert_at + j, b) end
  end

  doc = doc:walk(pass2)
  doc.meta = fix_meta(doc.meta)

  -- The TLDR paragraph sits before \begin{abstract} in the LaTeX, but pandoc
  -- moves the abstract into metadata, so the TLDR would land below it. Move
  -- the TLDR (a paragraph opening with bold "TLDR", before the first heading)
  -- into metadata too; the template prints it above the abstract.
  for i, b in ipairs(doc.blocks) do
    if b.t == "Header" then break end
    if b.t == "Para" and b.content[1] and b.content[1].t == "Strong"
        and stringify(b.content[1]):match("^TL;?DR") then
      doc.meta.tldr = pandoc.MetaBlocks{ b }
      doc.blocks:remove(i)
      break
    end
  end
  return doc
end
