-- quarto-authors.lua: a Pandoc Lua filter for ManuMD manuscripts.
--
-- ManuMD keeps authors in the Quarto authors and affiliations format
-- (https://quarto.org/docs/journals/authors.html). Pandoc's default
-- templates expect `author` to be a list of names, and print structured
-- authors wrongly. This filter replaces `author` (or `authors`) with the
-- authors' names, in order, so the default templates show them. It does
-- not print affiliations, ORCID iDs or corresponding authors: use Quarto,
-- or a journal template that reads these fields, for those.
--
-- Usage: pandoc paper.md --lua-filter quarto-authors.lua ...

local stringify = pandoc.utils.stringify

local function name_of(author)
  local kind = pandoc.utils.type(author)
  if kind == 'Inlines' or kind == 'string' then
    return stringify(author)
  end
  if kind ~= 'table' or author.name == nil then
    return nil
  end
  local name = author.name
  if pandoc.utils.type(name) ~= 'table' then
    return stringify(name)
  end
  if name.literal then
    return stringify(name.literal)
  end
  local parts = {}
  for _, key in ipairs({ 'given', 'dropping-particle', 'non-dropping-particle', 'family', 'suffix' }) do
    if name[key] then
      table.insert(parts, stringify(name[key]))
    end
  end
  return table.concat(parts, ' ')
end

function Meta(meta)
  local authors = meta.author or meta.authors
  if authors == nil then
    return nil
  end
  if pandoc.utils.type(authors) ~= 'List' then
    authors = pandoc.List({ authors })
  end
  local names = pandoc.List()
  for _, author in ipairs(authors) do
    local name = name_of(author)
    if name and name ~= '' then
      names:insert(pandoc.MetaInlines(pandoc.Inlines(name)))
    end
  end
  meta.author = names
  return meta
end
