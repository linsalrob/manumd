--[[
scientific-box.lua: numbered scientific boxes for Pandoc and Quarto.
Version 1.0.0, from ManuMD (https://github.com/linsalrob/manumd, issue #49).
MIT licence.

A scientific box is a fenced Div with the class scientific-box:

    ::: {#box:example .scientific-box}
    **Title of the box.**

    Any Markdown: paragraphs, lists, equations, citations, code blocks.
    :::

What the filter does, as ManuMD's preview does:

  * Boxes with a box: id are numbered in document order (Box 1, Box 2, ...),
    on their own counter. "Box N." goes before the bold first paragraph,
    or on a line of its own when there is none, unless the title already
    starts with "Box N". Boxes without a box: id, or marked {-} or
    .unnumbered, are not numbered.
  * References @box:x, [@box:x], -@box:x (the number only), @Box:x and
    [Panel @box:x] become "Box 1" (or "1", "Panel 1"), linked to the box.
    In a group with real citations, [@box:x; @Smith2020], the box goes into
    the citation's prefix, so citeproc formats "(Box 1; Smith 2020)". Run
    this filter before --citeproc.
  * LaTeX: a breakable tcolorbox, with code blocks as fvextra Verbatim that
    wraps long lines. The packages are added to header-includes.
  * Word: a bordered single-cell table holding the box's own paragraphs,
    lists and code, so it stays editable. No reference document needed.
  * Typst: a bordered, breakable #block around the box's own content.
  * HTML and other formats: the Div is kept, with its id and classes. Style
    it with scientific-box.css.

Without this filter Pandoc still keeps every box's content, but does not
number boxes, and @box:x becomes a missing citation.
--]]

local VERSION = '1.0.0'
local numbers = {}   -- box: label -> number
local any_box = false

local function warn(msg)
  io.stderr:write('[scientific-box ' .. VERSION .. '] ' .. msg .. '\n')
end

local function is_box(div)
  return div.classes:includes('scientific-box')
end

local function box_label(div)
  if div.identifier:match('^box:') and not div.classes:includes('unnumbered') then
    return div.identifier
  end
end

-- A manual "Box N" at the start of the title: a number, a Roman numeral or
-- a single letter, as ManuMD's preview reads it.
local function manual_number(text)
  local word = text:match('^[Bb][Oo][Xx]%s+(%w+)')
  if not word then return nil end
  word = word:gsub('[.:]$', '')
  if word:match('^%d+$') or word:lower():match('^[ivxlc]+$') or word:match('^%a$') then
    return word
  end
end

-- Pass 1: number the boxes in document order, outer before inner.
local function number_boxes(doc)
  local count = 0
  doc.blocks = doc.blocks:walk({
    traverse = 'topdown',
    Div = function(div)
      if not is_box(div) then return nil end
      any_box = true
      local label = box_label(div)
      if not label then return nil end
      count = count + 1
      if numbers[label] then
        warn('two boxes have the label ' .. label .. '; references go to the first')
      else
        numbers[label] = count
      end
      local first = div.content[1]
      local title = first and (first.t == 'Para' or first.t == 'Plain')
        and first.content[1] and first.content[1].t == 'Strong'
      if title then
        local manual = manual_number(pandoc.utils.stringify(first.content[1]))
        if manual then
          if manual ~= tostring(count) then
            warn('the box ' .. label .. ' is titled "Box ' .. manual .. '" but is Box ' .. count)
          end
          return div
        end
        first.content:insert(1, pandoc.Space())
        first.content:insert(1, pandoc.Strong({ pandoc.Str('Box\u{a0}' .. count .. '.') }))
      else
        div.content:insert(1, pandoc.Para({ pandoc.Strong({ pandoc.Str('Box\u{a0}' .. count .. '.') }) }))
      end
      return div
    end
  })
  return doc
end

-- Pass 2: references.
local function box_key(id)
  if id:match('^[Bb]ox:') then return 'box:' .. id:sub(5) end
end

local function box_ref(citation)
  local label = box_key(citation.id)
  local n = numbers[label]
  if not n then
    warn('no numbered box has the label ' .. label)
    return pandoc.Inlines({ pandoc.Str('¿' .. label .. '?') })
  end
  local out = pandoc.Inlines({})
  local link = pandoc.Link({ pandoc.Str(tostring(n)) }, '#' .. label)
  if #citation.prefix > 0 then
    -- [Panel @box:x] is "Panel 1": the prefix replaces "Box".
    out:extend(citation.prefix)
    out:insert(pandoc.Space())
  elseif citation.mode ~= 'SuppressAuthor' then
    out:insert(pandoc.Str('Box\u{a0}'))
  end
  out:insert(link)
  out:extend(citation.suffix)
  return out
end

local function Cite(cite)
  local boxes, others = 0, 0
  for _, c in ipairs(cite.citations) do
    if box_key(c.id) then boxes = boxes + 1 else others = others + 1 end
  end
  if boxes == 0 then return nil end
  if others == 0 then
    local out = pandoc.Inlines({})
    for i, c in ipairs(cite.citations) do
      if i > 1 then out:extend({ pandoc.Str(','), pandoc.Space() }) end
      out:extend(box_ref(c))
    end
    return out
  end
  -- Mixed: each box reference goes into the next real citation's prefix,
  -- or after the last one, so citeproc keeps the group together.
  local kept, pending = {}, pandoc.Inlines({})
  for _, c in ipairs(cite.citations) do
    if box_key(c.id) then
      if #pending > 0 then pending:extend({ pandoc.Str(';'), pandoc.Space() }) end
      pending:extend(box_ref(c))
    else
      if #pending > 0 then
        local prefix = pandoc.Inlines(pending)
        prefix:extend({ pandoc.Str(';') })
        if #c.prefix > 0 then prefix:insert(pandoc.Space()); prefix:extend(c.prefix) end
        c.prefix = prefix
        pending = pandoc.Inlines({})
      end
      table.insert(kept, c)
    end
  end
  if #pending > 0 then
    local last = kept[#kept]
    local suffix = pandoc.Inlines(last.suffix)
    suffix:extend({ pandoc.Str(';'), pandoc.Space() })
    suffix:extend(pending)
    last.suffix = suffix
  end
  cite.citations = kept
  return cite
end

-- Pass 3: the box itself, by output format.
local LATEX_BOX = [[
\usepackage[breakable,skins]{tcolorbox}
\usepackage{fvextra}
\newtcolorbox{scientificbox}{breakable, enhanced, colback=white, colframe=black!55, boxrule=0.5pt, arc=1pt, left=6pt, right=6pt, top=6pt, bottom=6pt, before skip=10pt, after skip=10pt}]]

local function latex_code(block)
  if block.text:find('\\end{Verbatim}', 1, true) then return nil end
  return pandoc.RawBlock('latex',
    '\\begin{Verbatim}[breaklines, breakanywhere, fontsize=\\small]\n' .. block.text .. '\n\\end{Verbatim}')
end

-- A single-cell table with a thin grey border, the full text width.
local DOCX_OPEN = [[<w:tbl><w:tblPr><w:tblW w:w="5000" w:type="pct"/><w:tblBorders><w:top w:val="single" w:sz="6" w:space="0" w:color="777777"/><w:left w:val="single" w:sz="6" w:space="0" w:color="777777"/><w:bottom w:val="single" w:sz="6" w:space="0" w:color="777777"/><w:right w:val="single" w:sz="6" w:space="0" w:color="777777"/></w:tblBorders><w:tblLayout w:type="fixed"/><w:tblCellMar><w:top w:w="115" w:type="dxa"/><w:left w:w="160" w:type="dxa"/><w:bottom w:w="115" w:type="dxa"/><w:right w:w="160" w:type="dxa"/></w:tblCellMar><w:tblLook w:val="0000"/></w:tblPr><w:tblGrid><w:gridCol w:w="9360"/></w:tblGrid><w:tr><w:tc><w:tcPr><w:tcW w:w="5000" w:type="pct"/></w:tcPr>]]
local DOCX_CLOSE = '</w:tc></w:tr></w:tbl>'

local function wrap_box(div)
  if not is_box(div) then return nil end
  if FORMAT:match('latex') or FORMAT:match('beamer') then
    div.content = div.content:walk({ CodeBlock = latex_code })
    local blocks = pandoc.Blocks({ pandoc.RawBlock('latex', '\\begin{scientificbox}') })
    if div.identifier ~= '' then
      blocks:insert(pandoc.RawBlock('latex', '\\phantomsection\\label{' .. div.identifier .. '}'))
    end
    blocks:extend(div.content)
    blocks:insert(pandoc.RawBlock('latex', '\\end{scientificbox}'))
    return blocks
  elseif FORMAT == 'docx' then
    -- The Div keeps its id, which Pandoc writes as a bookmark for links.
    local last = div.content[#div.content]
    local inner = pandoc.Blocks({ pandoc.RawBlock('openxml', DOCX_OPEN) })
    inner:extend(div.content)
    -- A table cell must end with a paragraph.
    if not last or last.t == 'Table' or last.t == 'Div' then
      inner:insert(pandoc.RawBlock('openxml', '<w:p/>'))
    end
    inner:insert(pandoc.RawBlock('openxml', DOCX_CLOSE))
    div.content = inner
    return div
  elseif FORMAT == 'typst' then
    local inner = pandoc.Blocks({ pandoc.RawBlock('typst', '#block(width: 100%, stroke: 0.5pt + luma(120), radius: 2pt, inset: 8pt, breakable: true)[') })
    inner:extend(div.content)
    inner:insert(pandoc.RawBlock('typst', ']'))
    div.content = inner
    return div
  end
  return nil
end

local function add_header(meta)
  if not any_box or not (FORMAT:match('latex') or FORMAT:match('beamer')) then return meta end
  local raw = pandoc.MetaBlocks({ pandoc.RawBlock('latex', LATEX_BOX) })
  local h = meta['header-includes']
  if h == nil then
    meta['header-includes'] = pandoc.MetaList({ raw })
  elseif pandoc.utils.type(h) == 'List' then
    h:insert(raw)
    meta['header-includes'] = h
  else
    meta['header-includes'] = pandoc.MetaList({ h, raw })
  end
  return meta
end

function Pandoc(doc)
  doc = number_boxes(doc)
  doc.blocks = doc.blocks:walk({ Cite = Cite })
  doc.blocks = doc.blocks:walk({ Div = wrap_box })
  doc.meta = add_header(doc.meta)
  return doc
end
