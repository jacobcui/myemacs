-- mermaid.lua - pandoc filter that makes ```mermaid blocks renderable in a browser.
--
-- Why this is needed:
--   Left alone, pandoc turns a ```mermaid fence into
--
--       <pre class="mermaid"><code>flowchart TB ...</code></pre>
--
--   Mermaid's auto-run reads `element.innerHTML`, so it receives the literal
--   string "<code>flowchart TB ..." as the diagram source.  It cannot detect a
--   diagram type and replaces the node with its "Syntax error in text" graphic.
--
--   Emitting a bare <div class="mermaid"> whose *text content* is the diagram
--   source fixes this.  The text is HTML-escaped so it cannot alter the page
--   structure; mermaid decodes the entities back before parsing, so markup such
--   as <br/> inside labels still becomes a real line break.
--
-- Usage:
--   pandoc --lua-filter=mermaid.lua --include-in-header=mermaid-header.html ...

local function escape_html(s)
  s = s:gsub("&", "&amp;")
  s = s:gsub("<", "&lt;")
  s = s:gsub(">", "&gt;")
  return s
end

function CodeBlock(el)
  if el.classes:includes("mermaid") then
    return pandoc.RawBlock("html", '<div class="mermaid">' .. escape_html(el.text) .. "</div>")
  end
  return nil
end
