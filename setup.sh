#!/usr/bin/env bash
set -euo pipefail

# ── os detection ─────────────────────────────────────────────────
OS="$(uname -s)"
case "$OS" in
    Darwin)  IS_MACOS=1 ; IS_LINUX=0 ;;
    Linux)   IS_MACOS=0 ; IS_LINUX=1 ;;
    *)       echo "Unsupported OS: $OS"; exit 1 ;;
esac

# ── helpers ──────────────────────────────────────────────────────
SED_INPLACE=(-i)
if [ "$IS_MACOS" -eq 1 ]; then
    SED_INPLACE=(-i '')
fi

install_pkgs() {
    if [ "$IS_MACOS" -eq 1 ]; then
        HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1 \
            brew install --yes "$@" 2>/dev/null || true
    else
        sudo apt-get update -qq
        sudo apt-get install -y "$@"
    fi
}

# ── dependencies ─────────────────────────────────────────────────
echo "==> Installing dependencies..."
if [ "$IS_MACOS" -eq 1 ]; then
    install_pkgs ripgrep font-jetbrains-mono-nerd-font the_silver_searcher
else
    install_pkgs ripgrep silversearcher-ag fonts-dejavu-core fonts-liberation
fi

# LSP language servers (both platforms)
echo "==> Installing LSP language servers..."
npm i -g typescript typescript-language-server @vtsls/language-server pyright 2>/dev/null || true

# ── clean stale org .elc files ───────────────────────────────────
echo "==> Cleaning stale Org .elc files..."
ORG_DIR=""
for candidate in \
    "/Applications/Emacs.app/Contents/Resources/lisp/org" \
    "/opt/homebrew/Cellar/emacs-plus"*"/libexec/emacs"*"/lisp/org" \
    "/usr/share/emacs"*"/lisp/org"; do
    if [ -d "$candidate" ] 2>/dev/null; then
        ORG_DIR="$candidate"
        break
    fi
done
if [ -n "$ORG_DIR" ]; then
    find "$ORG_DIR" -name "*.elc" -delete 2>/dev/null || true
    echo "    [done] cleaned $ORG_DIR"
else
    echo "    [skip] Org directory not found"
fi

# ── spacemacs config ─────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SPACEMACS="$HOME/.spacemacs"
REPO_SPACEMACS="$SCRIPT_DIR/.spacemacs"
REPO_EMACS="$SCRIPT_DIR/.emacs"

# The repo .spacemacs is the single source of truth (synced across laptops).
# deploy-spacemacs.sh installs it "smartly": it backs up the current file,
# reports per-section settings that exist only in ~/.spacemacs, and never
# touches ~/.spacemacs.local (machine-local settings, auto-loaded at the end
# of the shared config's user-config).  The legacy runtime patching further
# below only runs when there is NO repo .spacemacs and we patch a
# Spacemacs-generated ~/.spacemacs instead.
REPO_SPACEMACS_MODE=0
if [ -f "$REPO_SPACEMACS" ]; then
    REPO_SPACEMACS_MODE=1
    if [ -x "$SCRIPT_DIR/deploy-spacemacs.sh" ]; then
        echo "==> Deploying .spacemacs from repo (smart deploy)..."
        "$SCRIPT_DIR/deploy-spacemacs.sh"
    else
        echo "==> Installing .spacemacs from repo (plain copy)..."
        cp "$REPO_SPACEMACS" "$SPACEMACS"
        echo "    [done] copied to $SPACEMACS"
    fi
else
    if [ ! -f "$SPACEMACS" ]; then
        echo "No ~/.spacemacs found. Run Spacemacs once to generate it, then re-run this script."
        exit 1
    fi
    echo "==> Patching $SPACEMACS (no repo .spacemacs present)..."
fi

# also install .emacs from repo (user configs)
if [ -f "$REPO_EMACS" ]; then
    echo "==> Installing .emacs from repo..."
    cp "$REPO_EMACS" "$HOME/.emacs"
    echo "    [done] copied to $HOME/.emacs"
fi

# ── markdown preview assets ──────────────────────────────────────
# pandoc wrapper + page CSS + inlined mermaid.js, used by `C-c C-c p' in a
# Markdown buffer.  .spacemacs points `markdown-command' at these, which are
# installed to ~/.emacs.d/mermaid/ instead of being pasted into .spacemacs
# (the mermaid header alone is ~3.5 MB).  Non-fatal: a failure only means the
# preview keeps whatever assets are already installed.
if [ -x "$SCRIPT_DIR/deploy-mermaid.sh" ]; then
    echo "==> Deploying Markdown preview assets..."
    "$SCRIPT_DIR/deploy-mermaid.sh" \
        || echo "    [warn] deploy-mermaid.sh failed - Markdown preview keeps its existing assets"
fi

# replace a spacemacs var value if not already set to target
setval() {
    local key="$1" value="$2" file="$3"
    if grep -q "^[[:space:]]*${key}[[:space:]]*${value}" "$file"; then
        echo "    [skip] $key already $value"
    else
        sed "${SED_INPLACE[@]}" "s|^\([[:space:]]*${key}\)[[:space:]]\+.*|\1 ${value}|" "$file"
        echo "    [done] $key → $value"
    fi
}

# ---- legacy runtime patching ------------------------------------------
# Only when NO repo .spacemacs was deployed above.  When ~/.spacemacs came
# from the repo, patching it here would silently diverge it from the repo
# copy again; make those changes in ./.spacemacs and re-run setup.sh instead.
if [ "$REPO_SPACEMACS_MODE" -ne 1 ]; then

# load org early to prevent version mismatch
if grep -q "(require 'org)" "$SPACEMACS"; then
    echo "    [skip] org early-load already present"
else
    sed "${SED_INPLACE[@]}" '/^(defun dotspacemacs\/user-init/,/^  )$/{
        /^  )$/i\
  (require '"'"'org)
    }' "$SPACEMACS"
    echo "    [done] org early-load added"
fi

# enable server
setval 'dotspacemacs-enable-server' 't' "$SPACEMACS"

# auto-resume layouts
setval 'dotspacemacs-auto-resume-layouts' 't' "$SPACEMACS"

# enable git layer (magit)
if grep -q "^[[:space:]]*git[[:space:]]*$" "$SPACEMACS"; then
    echo "    [skip] git layer already present"
else
    sed "${SED_INPLACE[@]}" 's/^\([[:space:]]*\);; git$/\1git/' "$SPACEMACS"
    echo "    [done] git layer enabled"
fi

# enable lsp layer
if grep -q "^[[:space:]]*lsp[[:space:]]*$" "$SPACEMACS"; then
    echo "    [skip] lsp layer already present"
else
    sed "${SED_INPLACE[@]}" 's/^\([[:space:]]*\);; lsp$/\1lsp/' "$SPACEMACS"
    echo "    [done] lsp layer enabled"
fi

# add vue layer if missing
if grep -q "^[[:space:]]*vue[[:space:]]*$" "$SPACEMACS"; then
    echo "    [skip] vue layer already present"
else
    sed "${SED_INPLACE[@]}" "s/^\([[:space:]]*\)'(javascript$/\1'(javascript\n\1 vue/" "$SPACEMACS"
    echo "    [done] vue layer added"
fi

# add (treemacs) to user-config if missing
if grep -q '(treemacs)' "$SPACEMACS"; then
    echo "    [skip] (treemacs) already in user-config"
else
    sed "${SED_INPLACE[@]}" '/^(defun dotspacemacs\/user-config/,/^  )$/{
        /^  )$/i\
  (treemacs)
    }' "$SPACEMACS"
    echo "    [done] (treemacs) added to user-config"
fi

# exclude broken packages
if grep -q "code-review" "$SPACEMACS"; then
    echo "    [skip] code-review already excluded"
else
    sed "${SED_INPLACE[@]}" "s/^\([[:space:]]*\)dotspacemacs-excluded-packages '()/\1dotspacemacs-excluded-packages '(code-review)/" "$SPACEMACS"
    echo "    [done] code-review excluded"
fi
if grep -q "iswitchb" "$SPACEMACS"; then
    echo "    [skip] iswitchb already excluded"
else
    sed "${SED_INPLACE[@]}" "s/^\([[:space:]]*\)dotspacemacs-excluded-packages '(code-review)/\1dotspacemacs-excluded-packages '(code-review iswitchb)/" "$SPACEMACS"
    echo "    [done] iswitchb excluded"
fi

# use doom mode-line to avoid spaceline icon-font errors
if grep -q "dotspacemacs-mode-line-theme 'doom" "$SPACEMACS"; then
    echo "    [skip] doom mode-line already set"
else
    sed "${SED_INPLACE[@]}" "s/^\([[:space:]]*\)dotspacemacs-mode-line-theme .*/\1dotspacemacs-mode-line-theme 'doom/" "$SPACEMACS"
    echo "    [done] mode-line theme set to doom"
fi

# set font to JetBrainsMono Nerd Font
if grep -q "JetBrainsMono Nerd Font" "$SPACEMACS"; then
    echo "    [skip] JetBrainsMono Nerd Font already set"
else
    sed "${SED_INPLACE[@]}" 's/dotspacemacs-default-font.*"Source Code Pro"/dotspacemacs-default-font '"'"'("JetBrainsMono Nerd Font"/' "$SPACEMACS"
    echo "    [done] font set to JetBrainsMono Nerd Font"
fi

fi  # end legacy runtime patching (repo-mode skips)

echo "==> Done. Restart Emacs or SPC f e R to reload."
