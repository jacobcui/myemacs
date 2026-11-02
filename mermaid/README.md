# mermaid/ — Markdown preview assets

Installed to `~/.emacs.d/mermaid/` by `../deploy-mermaid.sh` (called from
`../setup.sh`). `.spacemacs` points `markdown-command` at the installed
`markdown-preview.sh`, so `C-c C-c p` / `SPC m p` (`markdown-preview`) in a
Markdown buffer pipes the buffer through:

```
buffer -> markdown-preview.sh -> pandoc --include-in-header=... -> HTML -> browser
```

`preview-base.html` is always included; the mermaid bits are added only when
the document actually contains a ```` ```mermaid ```` fence, so an ordinary
preview stays ~8 KB instead of ~3.5 MB.

## Choosing the width per preview

The CSS below sets the *default*. To override it for a single preview, pass
`--width` to the wrapper (or set `MARKDOWN_PREVIEW_WIDTH`):

```bash
./markdown-preview.sh --width 52em  < doc.md > doc.html
./markdown-preview.sh --width=700px < doc.md > doc.html
./markdown-preview.sh --width none  < doc.md > doc.html   # fill the window
MARKDOWN_PREVIEW_WIDTH=60ch ./markdown-preview.sh < doc.md > doc.html
```

Accepted values: `none`, or a CSS length — `em`, `rem`, `px`, `ch`, `ex`,
`vw`, `vh`, `%`; a bare number means px. Anything else is rejected (the value
is written into a `<style>` block, so it is validated rather than passed
through). The override is emitted as a second `<style>` block after
`preview-base.html`, so it wins by order.

Inside Emacs, `C-c C-c W` (or `SPC m W`) in a Markdown buffer opens a
completion menu of presets plus `custom...`; the choice is stored in the
buffer-local `my/markdown-preview-width`, which rewrites this buffer's
`markdown-command` to `...markdown-preview.sh --width=52em`. Plain
`C-c C-c p` / `SPC m p` then renders at that width until you pick `default`.
Choosing a width sets the buffer-local value only — other buffers and the
default stay at `--preview-measure`.

## Tuning the page (the "narrow column" knobs)

`preview-base.html` overrides pandoc's own template. Two CSS variables at the
top of its `<style>` block are the knobs:

```css
--preview-measure: 44em;   /* text column width  -> ~748px at the 17px body size */
html { font-size: 106.25%; }  /* body text size     -> 17px (100% = 16px)     */
```

| `--preview-measure` | column | feel |
|---|---|---|
| `36em` | ~612px | pandoc's default; cramped next to tables/code |
| `40em` | ~680px | ~80 characters per line, book-like |
| `44em` | ~748px | current — comfortable with tables and code |
| `60em` | ~1020px | wide; hard to track lines back to the next row |

`--preview-diagram-width` (default `1400px`) controls how far a mermaid
diagram may break out of the text column; diagrams are centred on the column
and shrink with the window, while prose keeps the narrow measure.

Editing the file here has no effect until it is deployed — or edit
`~/.emacs.d/mermaid/preview-base.html` directly on a laptop to try a value,
then port it back here (deploy backs up files it replaces, under
`~/.emacs.d/mermaid/.backup/`).

## Files

| file | role |
|---|---|
| `markdown-preview.sh` | pandoc wrapper used as `markdown-command` |
| `preview-base.html` | column width / font size / diagram breakout CSS |
| `mermaid.lua` | rewrites ```` ```mermaid ```` fences into `<div class="mermaid">` |
| `mermaid-header.html` | generated: mermaid.js + zoom controls inlined into `<head>` |
| `mermaid-zoom.css` | zoom/pan toolbar and fullscreen styling (source) |
| `mermaid-zoom.js` | renders diagrams, adds the toolbar (source) |
| `build-mermaid-header.sh` | regenerates `mermaid-header.html` |

`mermaid-header.html` is committed because it is what the preview needs at
runtime: inlining mermaid.js (rather than `<script src>`) is required because
`markdown-preview` opens the page from a `file://` URL and browsers refuse
`file://` subresources from a `file://` page. Committing it also means a fresh
clone previews diagrams with no node/npm install.

## Regenerating the header

Run after upgrading `@mermaid-js/mermaid-cli`, or after editing
`mermaid-zoom.css` / `mermaid-zoom.js`:

```bash
./build-mermaid-header.sh            # finds mermaid.min.js under nvm / homebrew
./build-mermaid-header.sh /path/to/mermaid.min.js
```

It rewrites `mermaid-header.html` (and vendors `mermaid.min.js` next to it as
the build input; that copy is not committed and not deployed). Then run
`../deploy-mermaid.sh` to install.

## Notes

- Diagram rendering in the *preview* is mermaid.js in the browser — no
  `mmdc` needed. `mmdc` is only used by `C-c C-c m` in Emacs to render the
  fence at point to an image file.
- The wrapper degrades gracefully: without `mermaid-header.html` pandoc would
  fail on the missing include, so the wrapper checks for the file and skips
  both the header and the Lua filter when it is absent (fences then render as
  plain code blocks).
