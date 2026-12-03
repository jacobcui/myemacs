#!/usr/bin/env bash
#
# markdown-preview.sh - pandoc wrapper used as `markdown-command' in Emacs.
#
# Reads Markdown on stdin and writes a standalone HTML page on stdout, which is
# what markdown-mode's `markdown-preview' (C-c C-c p / SPC m p) expects.
#
# preview-base.html is always included; it sets the body font size and the
# width of the text column (~748px), and lets mermaid diagrams break out wider.
# Edit the --preview-measure / html font-size rules there to re-tune the
# default for every preview.
#
# To override the width for ONE preview, pass --width (or set the env var):
#
#   markdown-preview.sh --width 52em  < doc.md > doc.html
#   markdown-preview.sh --width=700px < doc.md > doc.html
#   MARKDOWN_PREVIEW_WIDTH=none      markdown-preview.sh < doc.md > doc.html
#
# Accepted values: none (fill the window) or a CSS length such as 44em, 52rem,
# 700px, 60ch, 38vw; a bare number is read as px.  The override is emitted as
# a second <style> block *after* preview-base.html, so it wins by order
# without needing to rewrite that file.
#
# The mermaid Lua filter and the ~3.4 MB inlined mermaid.js header are added
# ONLY when the document actually contains a ```mermaid fence, so ordinary
# Markdown previews stay small and fast.
#
# See build-mermaid-header.sh for how mermaid-header.html is produced.

set -euo pipefail

MERMAID_DIR="$HOME/.emacs.d/mermaid"
WIDTH="${MARKDOWN_PREVIEW_WIDTH:-}"
WIDTH_CSS=""

usage() {
  awk 'NR > 1 && /^#/ { sub(/^# ?/, ""); print; next } NR > 1 && !/^#/ { exit }' "$0"
}

# Normalise one width value; prints the CSS length on success, nothing on
# failure.  Validated rather than passed through, because the value ends up
# inside a <style> block.
normalize_width() {
  local w="$1"
  [ "$w" = "none" ] && { printf '%s' "$w"; return 0; }
  # A bare number ("700") means pixels; "700em" etc. keeps its unit.
  case "$w" in
    *[!0-9.]*) : ;;
    *) w="${w}px" ;;
  esac
  if printf '%s' "$w" | grep -Eq '^[0-9]+(\.[0-9]+)?(em|rem|px|ch|ex|vw|vh|%)$'; then
    printf '%s' "$w"
  else
    return 1
  fi
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --width=*) WIDTH="${1#--width=}"; shift ;;
    --width)
      if [ "$#" -lt 2 ]; then
        echo "error: --width needs a value (e.g. --width 52em, --width none)" >&2
        exit 2
      fi
      WIDTH="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "error: unknown argument: $1" >&2; usage >&2; exit 2 ;;
  esac
done

if [ -n "$WIDTH" ]; then
  if ! NORMALIZED="$(normalize_width "$WIDTH")"; then
    echo "error: invalid width '$WIDTH' - use 'none' or a CSS length like 44em / 700px / 60ch" >&2
    exit 2
  fi
  WIDTH="$NORMALIZED"
fi

TMP="$(mktemp -t markdown-preview).md"
cleanup() {
  rm -f -- "$TMP"
  [ -n "$WIDTH_CSS" ] && rm -f -- "$WIDTH_CSS"
  return 0
}
trap cleanup EXIT
cat > "$TMP"

# --embed-resources inlines every local image as a base64 data: URI.
#
# This is REQUIRED, not cosmetic.  markdown-preview feeds the buffer to us on
# stdin and then calls browse-url-of-buffer, which writes our stdout to a
# throwaway file in $TMPDIR before handing it to the browser.  A relative
# <img src="images/01-home.png"> therefore gets resolved against $TMPDIR, not
# against the .md file, and every screenshot silently fails to load.
#
# We cannot fix this by changing directories: the child's cwd is already the
# buffer's default-directory, so pandoc *does* find each image - it just emits
# a relative path that stops being valid the moment the HTML is relocated.
# Inlining makes the page self-contained and location-independent.
#
# Same file:// constraint that forces mermaid.js to be inlined in
# mermaid-header.html below: a file:// page cannot pull in file:// subresources.
args=(--standalone --from=markdown --to=html --embed-resources)

# --highlight-style was renamed in pandoc 3.5 and the old spelling now prints a
# deprecation warning on stderr on every preview.  Probe the version so an older
# pandoc still renders instead of failing on an unknown flag.
PANDOC_VERSION="$(pandoc --version 2>/dev/null | awk '/^pandoc /{print $2; exit}')"
if [ -n "$PANDOC_VERSION" ] && [ "$(printf '3.5\n%s\n' "$PANDOC_VERSION" | sort -V | head -1)" = "3.5" ]; then
  args+=(--syntax-highlighting=pygments)
else
  args+=(--highlight-style=pygments)
fi

# Always applied. Guarded so a missing file degrades to pandoc's default
# styling instead of failing the whole preview.
if [ -f "$MERMAID_DIR/preview-base.html" ]; then
  args+=(--include-in-header="$MERMAID_DIR/preview-base.html")
fi

# Per-preview width override.  Appended after preview-base.html so that its
# plain `body { max-width: ... }' rules after (and therefore over) the
# default in that file.
if [ -n "$WIDTH" ]; then
  WIDTH_CSS="$(mktemp -t markdown-preview-width).css"
  {
    echo '<style>'
    echo "  /* --width $WIDTH (from markdown-preview.sh) */"
    echo "  body { max-width: $WIDTH; }"
    echo '</style>'
  } > "$WIDTH_CSS"
  args+=(--include-in-header="$WIDTH_CSS")
fi

# Match ```mermaid, ```{.mermaid ...} and ~~~mermaid fences.  The lua filter
# and the header go together: the filter emits <div class="mermaid">, which
# only means something once mermaid.js is inlined by the header.  Without the
# header (not deployed / partially installed) skip both, so the fence renders
# as a normal code block instead of a blank gap or a pandoc "file not found".
if grep -qE '^[[:space:]]*[`~]{3,}[^`~]*mermaid' "$TMP" \
   && [ -f "$MERMAID_DIR/mermaid.lua" ] \
   && [ -f "$MERMAID_DIR/mermaid-header.html" ]; then
  args+=(
    --lua-filter="$MERMAID_DIR/mermaid.lua"
    --include-in-header="$MERMAID_DIR/mermaid-header.html"
  )
fi

exec pandoc "${args[@]}" "$TMP"
