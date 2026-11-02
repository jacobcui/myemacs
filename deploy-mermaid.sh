#!/usr/bin/env bash
#
# deploy-mermaid.sh - install this repo's Markdown-preview assets onto the
# machine, at ~/.emacs.d/mermaid/.
#
# Same model as deploy-spacemacs.sh: the repo copy (./mermaid/) is the single
# source of truth.  Edit it here, commit and push, then run this script on
# each laptop.  Do not hand-edit the files under ~/.emacs.d/mermaid/ - the
# next deploy overwrites them (changed files are backed up first).
#
# What gets installed and what reads it:
#   markdown-preview.sh      pandoc wrapper; .spacemacs sets `markdown-command'
#                            to this file, so `C-c C-c p' / `SPC m p' uses it
#   preview-base.html        --include-in-header CSS: text column width,
#                            font size, mermaid breakout
#   mermaid.lua              pandoc filter: turns ```mermaid fences into
#                            <div class="mermaid"> for mermaid.js
#   mermaid-header.html      <head> block with mermaid.js + zoom controls
#                            inlined (generated, committed so a fresh clone
#                            previews diagrams with no npm/node install)
#   mermaid-zoom.css/.js     sources folded into mermaid-header.html
#   build-mermaid-header.sh  regenerates mermaid-header.html (needs mermaid-cli)
#
# Deliberately NOT installed: mermaid.min.js (the vendored 3.5 MB copy the
# build script uses as input) - it is embedded in mermaid-header.html already.
#
# Usage:
#   ./deploy-mermaid.sh [--dry-run] [--force] [--quiet]
#
#   --dry-run  report what would change; touch nothing.
#   --force    reinstall even when the target directory is already identical.
#   --quiet    install only; skip the per-file report.
#
# Env override (mainly for testing):
#   MERMAID_TARGET   destination directory (default: $HOME/.emacs.d/mermaid)

set -euo pipefail

DRY_RUN=0
FORCE=0
QUIET=0

usage() {
    awk 'NR > 1 && /^#/ { sub(/^# ?/, ""); print; next } NR > 1 && !/^#/ { exit }' "$0"
}

for arg in "$@"; do
    case "$arg" in
        --dry-run) DRY_RUN=1 ;;
        --force)   FORCE=1 ;;
        --quiet)   QUIET=1 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unknown option: $arg" >&2; usage >&2; exit 2 ;;
    esac
done

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/mermaid"
TARGET_DIR="${MERMAID_TARGET:-$HOME/.emacs.d/mermaid}"

# Keep this list explicit: copying * would drag mermaid.min.js (3.5 MB build
# input) and any stray editor backups into the installed directory.
FILES=(
    markdown-preview.sh
    preview-base.html
    mermaid.lua
    mermaid-zoom.css
    mermaid-zoom.js
    mermaid-header.html
    build-mermaid-header.sh
)

if [ ! -d "$SOURCE_DIR" ]; then
    echo "ERROR: no $SOURCE_DIR - run this script from a clone of the myemacs repo." >&2
    exit 1
fi

missing=()
for f in "${FILES[@]}"; do
    [ -f "$SOURCE_DIR/$f" ] || missing+=("$f")
done
if [ "${#missing[@]}" -gt 0 ]; then
    echo "ERROR: missing source file(s) in $SOURCE_DIR: ${missing[*]}" >&2
    echo "       mermaid-header.html is generated; recreate it with:" >&2
    echo "       ./mermaid/build-mermaid-header.sh   (needs @mermaid-js/mermaid-cli)" >&2
    exit 1
fi

# ---------------------------------------------------------------- classify
changed=()
same=()
absent=()
for f in "${FILES[@]}"; do
    if [ ! -e "$TARGET_DIR/$f" ]; then
        absent+=("$f")
    elif cmp -s "$SOURCE_DIR/$f" "$TARGET_DIR/$f"; then
        same+=("$f")
    else
        changed+=("$f")
    fi
done

todo=$(( ${#changed[@]} + ${#absent[@]} ))
if [ "$todo" -eq 0 ] && [ "$FORCE" -ne 1 ]; then
    if [ "$DRY_RUN" -eq 1 ]; then
        echo "[dry-run] $TARGET_DIR already matches ./mermaid - nothing to do."
        echo "[dry-run] no changes were made."
    else
        echo "[skip] $TARGET_DIR already matches ./mermaid."
    fi
    exit 0
fi

if [ "$QUIET" -ne 1 ]; then
    echo "==> $TARGET_DIR"
    # Guarded loops: macOS ships bash 3.2, where "${arr[@]}" on an empty array
    # trips `set -u' ("arr[@]: unbound variable").
    if [ "${#absent[@]}" -gt 0 ]; then
        for f in "${absent[@]}"; do echo "    [install] $f"; done
    fi
    if [ "${#changed[@]}" -gt 0 ]; then
        for f in "${changed[@]}"; do echo "    [replace] $f"; done
    fi
    if [ "${#same[@]}" -gt 0 ] && [ "$todo" -lt "${#FILES[@]}" ]; then
        echo "    [ok]      ${#same[@]} file(s) already identical"
    fi
fi

if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] no changes were made."
    exit 0
fi

# ---------------------------------------------------------------- install
mkdir -p "$TARGET_DIR"

# Back up the files this run overwrites, once per run, so a hand-tuned
# preview-base.html is recoverable.  Keep the 3 most recent backup dirs.
if [ "${#changed[@]}" -gt 0 ]; then
    stamp="$(date +%Y%m%d-%H%M%S)"
    backup_dir="$TARGET_DIR/.backup/$stamp"
    mkdir -p "$backup_dir"
    for f in "${changed[@]}"; do
        cp -p "$TARGET_DIR/$f" "$backup_dir/$f"
    done
    echo "    [backup] $backup_dir"
    ls -1dt "$TARGET_DIR"/.backup/*/ 2>/dev/null | tail -n +4 \
        | while IFS= read -r d; do rm -rf -- "$d"; done || true
fi

for f in "${FILES[@]}"; do
    install -m 0644 "$SOURCE_DIR/$f" "$TARGET_DIR/$f"
done
# Shell entry points have to stay executable: `.spacemacs' runs them by path.
chmod 0755 "$TARGET_DIR/markdown-preview.sh" "$TARGET_DIR/build-mermaid-header.sh"

echo "    [done] installed ${#FILES[@]} file(s) into $TARGET_DIR"
echo ""
echo "==> Done. Markdown preview (C-c C-c p / SPC m p) uses the new assets immediately;"
echo "    no Emacs restart needed."
