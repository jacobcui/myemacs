# 🚀 myemacs — A modern, batteries-included Spacemacs configuration

> A personal Spacemacs / Emacs setup that's been refined over 12 years, optimized
> for fast keyboard-driven editing, a rich **LSP / language-server** workflow,
> **Jira** and **magit** integrations, and `mermaid`-rendered **Markdown previews** —
> all with a safe deployment model for syncing across multiple laptops.

[![Spacemacs](https://img.shields.io/badge/Spacemacs-%23175537.svg?style=flat&logo=spacemacs&logoColor=white)]()
[![GNU Emacs](https://img.shields.io/badge/Emacs-30.2-%237F5AB6.svg?style=flat&logo=gnu-emacs&logoColor=white)]()
[![Vim keybindings](https://img.shields.io/badge/editing-evil%20%2F%20vim-%2300A98F.svg?style=flat)]()
[![LSP](https://img.shields.io/badge/LSP-language%20servers-%232366D3.svg?style=flat)]()
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

---

## Why this configuration?

This repo is the **single source of truth** for my Spacemacs setup, and it's built
to be *safely shared across machines* instead of hand-editing `~/.spacemacs` on
each laptop. It solves real problems people hit with Emacs/Spacemacs:

- **Version-controlled, machine-portable config.** Edit once, deploy everywhere.
- **Machine-local settings never get clobbered.** Per-host tweaks live in a
  separate `~/.spacemacs.local` that deploys never touch.
- **A "smart" deploy flow** that backs up, diffs, and reports before overwriting —
  no more losing local settings to a bad sync.

---

## ✨ Highlights

### 🔎 Fast, modern search & navigation
- `ag` / `rg` / `pt` / `ack` configured with Spacemacs' search tools
  (see [`SPACEMACS-SETUP.md`](SPACEMACS-SETUP.md)).
- **Projectile**-powered project switching, file find, and search
  (`SPC p p`, `SPC p f`, `SPC p s s`).
- **avy** quick jumps, **imenu** function navigation, and a live LSP **outline
  sidebar** (`SPC t O`).

### 🧠 First-class LSP / language-server integration
Works out of the box for the languages this setup is tuned for:

| Language | Language server |
|----------|-----------------|
| Python   | pyright + ruff formatter |
| TypeScript / JavaScript / Vue | Volar + `typescript-language-server` |
| SQL      | `sqls` (built into `lsp-mode`) |

Full go-to-definition, references, rename, hover docs, formatting, and code
actions from the Spacemacs LSP layer.

### ✅ Magit + inline blame with host-aware links
- Toggle inline **git blame** (blamer) — `SPC g B`.
- Jump straight from a line to its **commit or PR in the browser** — `SPC g o` /
  `SPC g O` — automatically building the right URL for **GitHub, Azure DevOps,
  GitLab, or Bitbucket**.

### 📋 A Jira Cloud dashboard inside Emacs
A magit-style tabular Jira dashboard (`SPC o j`): board views, **sprint** and
**fix-version** filters (with real-name completion), pagination, and a
`customize` setup screen. Credentials come from `~/.authinfo`, not the repo.

### 📬 Email inside Emacs (Gnus + IMAP)
Read, reply to, search and file mail with **Gnus/nnimap** — nothing to install
beyond Emacs. Credentials are read from `~/.env` (`MAIL_*`), so no secret is
committed. `SPC o e i` opens the INBOX, `SPC o e c` composes, and
`SPC o e s` searches every mailbox server-side. See
[`AGENT.md`](AGENT.md#mail-gnus--nnimap-configured-from-env).

### 📝 Markdown preview with live mermaid diagrams
Press `SPC m p` to render a Markdown buffer as a clean HTML page that renders
`mermaid` code-fence diagrams in the browser — with per-buffer column-width
presets (`SPC m W`). No node/npm needed to preview:

```
buffer -> markdown-preview.sh -> pandoc (+mermaid.lua) -> HTML -> browser
```

### 🧱 Vim modal editing everywhere
Evil-mode vim keybindings with Powerline-style theming, **`fd`** escape,
smartparens, and evil text objects — including `ai` / `ii` indent objects that
make selecting/deleting whole Python functions trivial.

### 🗂️ A printable, trilingual Spacemacs cheat-sheet
The bundled `shortcuts/` page is a **self-contained HTML keybinding reference**
in **简体中文 / 繁體中文 / English** with live search and print styles. Open it
straight from the browser:

- **Live demo**: open [`shortcuts/index.html`](shortcuts/index.html) directly, or
  `cd shortcuts && python3 -m http.server 8000`.
- Hunt for a binding with instant search (`SPC + f + f` → type `ff`).
- Keyboard-driven and printable via `Cmd/Ctrl + P`.

---

## 📦 What's inside

```
myemacs/
├── .spacemacs               # ★ Canonical Spacemacs config (single source of truth)
├── .gitignore               # Keeps packages, caches & secrets out of git
├── deploy-spacemacs.sh      # Smart deploy: backup + report + install config
├── deploy-mermaid.sh        # Installs ./mermaid/ assets (Markdown preview)
├── setup.sh                 # Install deps + run both deployers (macOS & Ubuntu)
├── setup-dev-env.sh         # Install uv tools & LSP servers for development
├── add-project.sh           # Add current dir to Projectile known projects
├── go-to-project.sh         # Quick Projectile navigation helper
├── install-tree-sitter-grammars.sh
├── install_30.2.sh          # Emacs 30.2 bootstrap helper
├── mermaid/                 # Markdown preview: pandoc wrapper, CSS, mermaid.js
│   └── preview-base.html    #   column-width & font-size knobs
├── shortcuts/               # Trilingual Spacemacs cheat-sheet (self-contained)
├── sql-setup-guide.md       # Secure SQL password storage (authinfo / GPG)
├── AZURE-SQL-SETUP.md       # Azure SQL Server + Spacemacs setup guide
├── SPACEMACS-SETUP.md       # Search-tool installation & config guide
├── DEBUG.md                 # SQL-connection debugging walkthrough
├── AGENT.md                 # Agent/editor guidelines for this config
└── README.md                # This file
```

---

## 🚀 Quick start

### 1. Install Spacemacs
Follow the [official Spacemacs install](https://github.com/syl20bnr/spacemacs), or
use the bundled helpers. Requires Emacs ≥ 30 for best tree-sitter support.

### 2. Deploy the configuration
```bash
# Clone
git clone https://github.com/jacobcui/myemacs.git
cd myemacs

# Install + deploy everything (macOS or Ubuntu/Debian)
./setup.sh

# ...or deploy pieces individually
./deploy-spacemacs.sh       # installs ./.spacemacs → ~/.spacemacs
./deploy-mermaid.sh         # installs ./mermaid/ → ~/.emacs.d/mermaid/
```

### 3. First launch
1. Start Emacs — Spacemacs installs packages on first run.
2. Reload config with `SPC f e R`.
3. Install the **"Symbols Nerd Font Mono"** font for modeline icons:
   `M-x nerd-icons-install-fonts`, then restart.

### 4. Per-machine settings
Anything machine-local (absolute paths, fonts, host-specific helpers) belongs in
`~/.spacemacs.local` — it's auto-loaded at the end of `user-config` and survives
every deploy. Never hand-edit `~/.spacemacs`; it's a managed copy.

The mail account is the exception: it is read from `~/.env` (`MAIL_*`
variables, mode 600) so each laptop keeps its own credentials, and a
`~/.emacs.d/.cache/mail-authinfo` file is generated from it at startup.

---

## 🔐 Credentials & security

This repository contains **no credentials, tokens, or secrets**. Real passwords and
API tokens are read at runtime from local files, never committed:

- **Mail** password → `~/.env` (`MAIL_PASSWORD`); Gnus reads it at startup and
  regenerates `~/.emacs.d/.cache/mail-authinfo` (0600) from it. Keep `~/.env`
  at mode 600.
- **SQL** passwords → `~/.authinfo` via `auth-source-search`.
- **Jira** API token → `~/.authinfo` (`machine <your-site>.atlassian.net`).

`~/.env` and the generated authinfo file are outside the repo and are never
touched by the deploy scripts.

See [`sql-setup-guide.md`](sql-setup-guide.md) and
[`AZURE-SQL-SETUP.md`](AZURE-SQL-SETUP.md) for the recommended credential setup.
If you fork or share this config, be sure to keep real secrets out of `git`.

---

## 🧰 Requirements

- **Emacs** ≥ 30 (tree-sitter grammars via `install-tree-sitter-grammars.sh`)
- **Git** with SSH auth (GitHub / Azure DevOps / GitLab / Bitbucket) for blame & push
- **pandoc** + (optional) **mermaid-cli** for Markdown preview
- **ripgrep** / **silversearcher-ag** for fast search
- macOS (Homebrew) or Ubuntu/Debian supported

---

## 📚 Documentation

| Guide | What it covers |
|-------|----------------|
| [SPACEMACS-SETUP.md](SPACEMACS-SETUP.md) | Search tools (ag/rg/pt/ack), vterm, server mode |
| [sql-setup-guide.md](sql-setup-guide.md) | Secure SQL password storage (authinfo / GPG) |
| [AZURE-SQL-SETUP.md](AZURE-SQL-SETUP.md) | Azure SQL Server connections in Spacemacs |
| [DEBUG.md](DEBUG.md) | Step-by-step SQL-connection debugging |
| [shortcuts/README.md](shortcuts/README.md) | Editing the trilingual cheat-sheet |
| [mermaid/README.md](mermaid/README.md) | Tuning the Markdown-preview page |
| [AGENT.md](AGENT.md) | Editing guidelines for this config |

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! This is a personal config,
but the deploy scripts and Markdown-preview / shortcuts tooling are general enough
to be useful to others.

- Open an [issue](https://github.com/jacobcui/myemacs/issues) for bugs or ideas.
- Fork and send a pull request for improvements.
- If you adapt this for your own machines, keep secrets out of the repo and lean on
  `~/.spacemacs.local` for machine-specific tweaks.

---

## 📄 License

MIT © Jacob Cui

---

*Built with Spacemacs. Keywords: spacemacs config, emacs dotfiles, doom, evil mode,
vim bindings, LSP, language server, pyright, typescript, vue, jira in emacs, magit,
org-mode, mermaid markdown preview, treemacs, projectile.*