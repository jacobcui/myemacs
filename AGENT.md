# My Emacs Configuration

## Project Overview

This repository contains my Spacemacs configuration for syncing across multiple laptops.

## Configuration Structure

### Configuration Files (single source of truth)

- **Canonical config**: `./.spacemacs` in this repository - the ONLY file to edit.
- **Live config**: `~/.spacemacs` on each laptop - a deployed copy managed by
  `./deploy-spacemacs.sh` (or `./setup.sh`).
- **Machine-local settings**: `~/.spacemacs.local` on each laptop - auto-loaded at the very end of
  `dotspacemacs/user-config` (guarded, only when the file exists) and NEVER touched by the deploy
  script, so it survives every deploy.

**Workflow**: edit `./.spacemacs`, commit and push, then run `./deploy-spacemacs.sh` on each laptop.
The deploy script:

1. backs up the current `~/.spacemacs` (`~/.spacemacs.bak.<timestamp>`, last 5 kept),
2. reports per-section settings that exist only in `~/.spacemacs` (content a plain copy would drop),
   so anything still wanted can be ported into `~/.spacemacs.local`, then
3. replaces `~/.spacemacs` with the repo file. Run `./deploy-spacemacs.sh --dry-run` to preview.

Do NOT hand-edit `~/.spacemacs` anymore: local edits are overwritten on the next deploy and never
reach other machines. Shared config belongs in `./.spacemacs`; laptop-only config (absolute paths,
per-host fonts/sizes, opened-files helpers, ...) belongs in `~/.spacemacs.local`. Note that the
overlay runs late, so it cannot change `dotspacemacs-*` startup knobs (theme, layers, server, ...) -
keep those common and in the repo file. Real Emacs state (recent files, places, layouts, customize
cache) lives under `~/.emacs.d/.cache` and is never affected by deploys.

## Current Customizations

### Org-Mode Configuration

#### Home/End Key Behavior
- Home/End keys should go to **beginning/end of line**, not top/bottom of file
- This applies to ALL evil states (insert, normal, emacs, motion)
- Implementation uses both global keybindings and org-mode-specific hooks

#### Trailing Whitespace
- Automatically remove trailing whitespace when saving org files
- Configured via `before-save-hook` in org-mode

#### Shift-Select
- `org-support-shift-select` is set to `'always`
- Allows using Shift+arrow keys to select text in org-mode

### Evil Mode / Vim Keybindings

- Using vim editing style (`dotspacemacs-editing-style 'vim`)
- User switches between vim mode and emacs mode (evil states)
- Custom keybindings must work in both modes

### Magit Configuration

- **Smart window reuse**: When opening files from Magit, reuse existing window if file is already open
- **Otherwise**: Opens in a new window (doesn't replace Magit buffer)
- **Keybinding**: `C-o` to explicitly open file in other window
- **Section visibility menu** (`SPC o m`): `SPC o m 1`/`2`/`3`/`4` show every section up to that level in a Magit buffer (`magit-section-show-level-1..4-all`); `SPC o m s`/`c`/`l` open status/commit/log. In a Magit buffer the plain `1`..`4` keys (`magit-section-show-level-N`) only expand the *surrounding* sections; the `SPC o m` variants act on the whole buffer.

### Jira Configuration

- **Client**: `jira.el` (listed in `dotspacemacs-additional-packages`) — magit-style tabular dashboard for Jira Cloud
- **Credentials**: `~/.authinfo` entry — `machine nsw-education.atlassian.net login <email> password <Jira API token>` (no `https://` prefix)
- **Entry points** (leader prefix `SPC o j`):
  - `SPC o j b` — open board dashboard (`jira-issues`)
  - `SPC o j m` — MY issues (all)
  - `SPC o j r` — open the **Jira setup screen** (`M-x customize-group RET my-jira`): edit URL, email, sprint boards, fix-version project, current sprint/version, and page size in one buffer; saving persists and re-applies
  - `SPC o j R` — re-apply settings to jira.el (after manual edits)
  - `M-x my/jira-test-connection` — verify URL + credentials (fetches my profile)
  - `SPC o j s` — show one issue by key
  - `SPC o j d` / `SPC o j D` — MY / ALL issues on a board id
- **Sprint filters** (prompts complete against the real sprint names; `my-jira-issues-fetch-all-pages` (default ON) loads EVERY matching issue into one screen by walking all `nextPageToken` pages — Jira Cloud caps each request at 100):
  - `SPC o j p` — MY issues in a sprint
  - `SPC o j a` — ALL issues in a sprint
  - Sprint naming varies: `Sprint NN` (≤36), `AI Sprint NN` (37–65), `AIE Sprint NN` (66+) — always pick from the completion list
- **Fix version filters** (completes against project AIE's versions):
  - `SPC o j v` — MY issues in a fix version
  - `SPC o j V` — ALL issues in a fix version
- **Behavior notes**: commands pin the query so every refresh (`?` → `g`/`l`, pagination) keeps the filter; empty prompt input falls back to the sprint/fix version configured in the setup screen (`SPC o j r`); typing a new name in the prompt also updates it for the session; completion is strict (rejects typos) but falls back to free text rather than aborting; name/version lists are cached 10 minutes.
- **Config knobs** (all in the Customize group `my-jira`, i.e. `SPC o j r`): `my-jira-url`, `my-jira-email`, `my-jira-sprint-boards` (default `'("1726" "1736")`), `my-jira-fix-version-project` (default `"AIE"`), `my-jira-current-sprint`, `my-jira-current-fix-version`, page size `my-jira-issues-max-results` (default 100; per-request cap, Jira Cloud clamps to 100 anyway), and `my-jira-issues-fetch-all-pages` (default `t`; set `nil` to page 100-at-a-time with `?` → `M-n`/`M-p`).  Saving any value re-applies it immediately.

### Mail (Gnus + nnimap, configured from `~/.env`)

- **Client**: Gnus with `nnimap` + `smtpmail` (all built into Emacs). No
  `mu`, `mbsync`, `notmuch` or other binary is required, so it works on a
  machine without root; the mu4e/notmuch Spacemacs layers are not used.
- **Account settings** are read from `~/.env` at startup (keep it at mode
  600): `MAIL_ADDRESS`, `MAIL_USERNAME` (the typo `MAIL_USERNAE` is also
  accepted), `MAIL_PASSWORD`, `MAIL_INCOMING_SERVER`, `MAIL_IMAP_PORT`,
  `MAIL_OUTGOING_SERVER`, `MAIL_SMTP_PORT`; optional `MAIL_FULL_NAME`.
  `MAIL_POP3_PORT` is ignored (IMAP is used).
- **Generated credentials**: `~/.emacs.d/.cache/mail-authinfo` (mode 0600,
  gitignored) is rewritten from `~/.env` only when it changes, so the
  password stays out of the repo. `~/.authinfo` is left to the Jira entry.
- **Entry points** (leader prefix `SPC o e`):
  - `SPC o e e` — Gnus group buffer
  - `SPC o e i` — INBOX
  - `SPC o e c` — compose (starts Gnus first so the sent copy is archived)
  - `SPC o e s` — search all mail server-side
  - `SPC o e a` / `t` / `d` — Archive / Trash / Drafts
  - `SPC o e m` — move the current article to a mailbox
- **Search** uses IMAP SEARCH syntax, e.g.
  `from:jacob subject:invoice since:2026-11-01`. For an arbitrary selection
  of groups (e.g. marked ones) use `M-x
  gnus-group-read-ephemeral-search-group`.
- **Sending**: `smtpmail` over SSL (port 465) with auth-source credentials;
  `Gcc` is set to `nnimap+cloudrevel:INBOX.Sent`. Attachments: `C-c C-a` in
  the message buffer.
- **Mailboxes** are auto-subscribed from the server on first run
  (`gnus-check-new-newsgroups t`); folder names are the server's
  `INBOX.*` names. Deleting an article marks it and nnimap expunges when
  you leave the group.
- **After editing `~/.env`**: `M-x my/mail-setup` (or `SPC f e R`) re-reads
  it; `M-x my/mail-open-inbox` checks the connection.
- **Code**: the "Mail: Gnus over IMAP" block at the end of
  `dotspacemacs/user-config` in `.spacemacs` (before the machine-local
  overrides); the `gnus` layer is enabled in `dotspacemacs-configuration-layers`.

### SQL Configuration

- **SQL layer**: Enabled for SQL file editing
- **sqlcmd**: MS SQL Server command-line tool (instead of osql which isn't available on macOS)
- **sqls**: SQL language server for IDE features (completion, go-to-definition, etc.)
  - Note: SQL language server support is built into `lsp-mode`, not a separate package
  - Install the `sqls` binary (see below), then LSP will use it automatically
- **Saved connections**: Configured in `sql-connection-alist` (use `M-x sql-connect`)
- **Password storage**: Uses `~/.authinfo` or `~/.authinfo.gpg` for secure credential storage
- **LSP features**: Auto-enabled when opening .sql files

#### Installing sqls

```bash
# Option 1: Using Homebrew (recommended for macOS)
brew install sqls

# Option 2: Using Go
go install github.com/sqls-server/sqls@latest
```

#### Storing SQL Passwords Securely

**Option 1: Plain text authinfo (easier)**

Create `~/.authinfo`:
```
machine localhost port 1433 login sa password YourPassword123
machine prod-server port 1433 login myuser password MySecurePassword
```

**Option 2: Encrypted authinfo (more secure)**

Create `~/.authinfo.gpg` (encrypted with GPG):
```
machine localhost port 1433 login sa password YourPassword123
```

Then encrypt it:
```bash
gpg --symmetric --cipher-algo AES256 ~/.authinfo
# This creates ~/.authinfo.gpg - delete the unencrypted ~/.authinfo after
```

Emacs will automatically prompt for the GPG password when needed and cache it.

**Option 3: Environment variables**

Set in your shell profile (`~/.zshrc` or `~/.bashrc`):
```bash
export MSSQL_PASSWORD="YourPassword123"
```

Then reference in `.spacemacs` with `(getenv "MSSQL_PASSWORD")`.

#### Using saved connections

1. Open Emacs
2. Press `M-x sql-connect` (or `SPC SPC sql-connect` in Spacemacs)
3. Choose your connection name (e.g., `my-mssql-local`)
4. A SQL buffer will open, connected to your database
5. Type SQL queries and press `C-c C-c` to execute

#### Configuring sqls connections

You can also configure connections in `~/.config/sqls/config.yml`:

```yaml
lowercaseKeywords: true
connections:
  - alias: local
    driver: mssql
    dataSourceName: sqlserver://sa:YourPassword123@localhost:1433?database=master
  - alias: prod
    driver: mssql
    dataSourceName: sqlserver://user:pass@prod-server:1433?database=mydb
```

### Python Configuration

- **Python environment**: Uses `~/projects/myemacs/.venv` (Python 3.13.12)
- **LSP server**: pyright (installed globally via npm in nvm v24.13.1)
- **Formatter**: ruff
- **Configuration**: Set in `.spacemacs` with `lsp-pyright-python-executable`
- **Disabled servers**: Aggressively blocks unwanted LSP servers (ruff-lsp, pylsp, etc.)

### Vue/TypeScript/JavaScript Configuration

- **Node version**: nvm v24.13.1 (set as default with `nvm alias default v24.13.1`)
- **Vue LSP**: @vue/language-server (Volar) v3.3.9 - installed in nvm v24
- **TypeScript LSP**: typescript-language-server - installed in nvm v24
- **Path management**: Uses `exec-path-from-shell` to load nvm from shell
- **LSP settings**: 
  - `lsp-idle-delay` set to 0.5s to prevent premature requests
  - Symbol highlighting disabled to avoid "document not opened" errors
  - Validation and diagnostics in modeline disabled for better performance

### Minesweeper Configuration

- **Package kept installed**: `minesweeper` is declared in `dotspacemacs-additional-packages`. With `dotspacemacs-install-packages 'used-only`, Spacemacs deletes any installed package that isn't declared by a layer or listed there — that's why the package used to vanish from `~/.emacs.d/elpa` on restart.
- **Bigger font on start**: The minesweeper buffer is zoomed automatically via `text-scale-increase` (same mechanism as `SPC z x` +). Controlled by `my-minesweeper-zoom-steps` (default 4, ≈2.1x zoom).
- **Square board**: Characters are taller than wide (JetBrains Mono line 1.32em vs. char 0.6em), so a 10x10 board renders as a tall rectangle. Fixed by displaying each cell as "digit + one space" through a *display* text property (purely visual — the buffer still holds one character per cell). Controlled by `my-minesweeper-cell-pad` (default 1). The digit carries a `cursor` property so the point cursor sits on the cell itself, not on the padding space. Requires two small advices that halve the doubled display column: `my/minesweeper-position` and `my/minesweeper-next-line`, plus `my/minesweeper-previous-line` bound to `p`/`C-p`/evil `k`.
- **Optional square font**: Set `my-minesweeper-square-font` (e.g. `"Menlo"` or `"SF Mono"`) for even closer-to-square cells.
- All setup lives in the "Minesweeper" block at the end of `dotspacemacs/user-config` in `.spacemacs`.

### Markdown Preview (pandoc + mermaid)

- `markdown-command` is the wrapper in `./mermaid/`, installed per laptop to
  `~/.emacs.d/mermaid/` by `./deploy-mermaid.sh` (`./setup.sh` runs it).
  Never hard-code `/Users/<name>/...` for it in `.spacemacs` — it is built with
  `expand-file-name` from `~/`.
- `C-c C-c p` / `SPC m p` (`markdown-preview`) writes an HTML page and opens it
  in the browser. Page styling (17px text, ~748px column) lives in
  `mermaid/preview-base.html`; see `mermaid/README.md` for the width table.
- **Width per buffer**: `C-c C-c W` / `SPC m W` picks a width preset (or a
  custom `52em` / `700px` / `none`) and stores it in the buffer-local
  `my/markdown-preview-width`, rewriting that buffer's `markdown-command` to
  `...markdown-preview.sh --width=52em`. No effect on other buffers or the
  default. `markdown-mode` splits `markdown-command` on whitespace and runs it
  without a shell, hence the single `--width=W` token.
- Mermaid fences render via mermaid.js inlined in `mermaid-header.html` (needed
  because the page is opened from `file://`); `C-c C-c m` renders the fence at
  point to an image with `mmdc`. Regenerate the header with
  `./mermaid/build-mermaid-header.sh` after upgrading mermaid-cli, then
  `./deploy-mermaid.sh`.
- `mermaid.min.js` (3.5 MB build input) is **not** committed; the generated
  `mermaid-header.html` is, so a fresh clone previews diagrams without node/npm.

### Other Configurations

- **Whitespace cleanup**: `dotspacemacs-whitespace-cleanup 'trailing` (global)
- **Font**: JetBrainsMono Nerd Font, size 14. Modeline icons (doom-modeline) use `nerd-icons`, which requires the **"Symbols Nerd Font Mono"** font — install it with `M-x nerd-icons-install-fonts` on every new machine.
- **Mode line**: doom theme
- **Treemacs**: Opens automatically on startup
- **Outline window**: `SPC t O` (the letter O, not zero) toggles a right-hand
  `lsp-ui-imenu` side window listing the focused file's imenu entries (LSP
  document symbols in pyright/tsserver/Volar/sqls buffers, the major mode's own
  imenu elsewhere). From the treemacs window it falls back to the most recent
  file buffer.
  A 0.1 s debounced refresh runs from `window-selection-change-functions` and
  `window-buffer-change-functions`, so it follows focus/file switches; buffers
  without an imenu index keep the last outline. It is resizable (`C-x {` /
  `C-x }` or drag the divider) and remembers the width when closed.
  `SPC m g M` still opens it once on demand.
- **macOS**: Command key mapped to Control
- **vterm**: Requires cmake (installed via Homebrew)

## Editing Guidelines

When making changes to `.spacemacs`:

1. **Always read the file first** before editing (required by tooling)
2. **Edit only the repo copy** (`./.spacemacs`); machine-local tweaks go in
   `~/.spacemacs.local`, never in `~/.spacemacs`
3. **Check parentheses** carefully - Elisp is sensitive to unmatched parens
   (read all top-level forms or use `check-parens`)
4. **Deploy** with `./deploy-spacemacs.sh`, then reload config (`SPC f e R`)
   or restart Emacs to test
5. **Commit and push** changes, then run `./deploy-spacemacs.sh` on the other
   laptops

## Common Issues

### Org Version Mismatch
- **Solution**: Do NOT `(require 'org)` early in `dotspacemacs/user-init`
- Let Spacemacs load the correct org version from packages

### Home/End Keys Not Working
- Check if keybindings are set in all evil states
- Use `describe-key` (M-x describe-key) to debug what key sequence is being sent

### Trailing Whitespace Not Removed
- Ensure the org-mode hook is properly configured
- Check that `delete-trailing-whitespace` is in `before-save-hook`

### Garbled Modeline Icons (Normal state / major-mode icons show as boxes)
- The doom-modeline icons use `nerd-icons`, which renders glyphs with the **"Symbols Nerd Font Mono"** font (NOT all-the-icons fonts)
- **Fix**: Run `M-x nerd-icons-install-fonts` (or `C-u M-x nerd-icons-install-fonts` to skip the prompt), then restart Emacs
- Verify the font is registered with `fc-list | grep -i "symbols nerd font mono"`

## File Structure

```
myemacs/
├── .spacemacs          # Canonical Spacemacs config (single source of truth)
├── deploy-spacemacs.sh # Smart deploy: backup + report + install (never touches ~/.spacemacs.local)
├── deploy-mermaid.sh   # Installs ./mermaid/ assets to ~/.emacs.d/mermaid/ (backup + report)
├── mermaid/            # Markdown preview assets: pandoc wrapper, CSS, mermaid.js header
├── setup.sh            # Emacs installation script (calls both deploy scripts)
├── AGENT.md            # This file
└── README.md           # (if needed)
```

Per laptop: `~/.spacemacs` is a deployed copy of `./.spacemacs`;
`~/.spacemacs.local` holds machine-local settings (created as a commented
template by the first deploy).

## Setup on New Machine

1. Clone this repository
2. Run `./deploy-spacemacs.sh` (installs `./.spacemacs` to `~/.spacemacs` and
   creates a `~/.spacemacs.local` template for machine-local settings) and
   `./deploy-mermaid.sh` (installs the Markdown preview assets to
   `~/.emacs.d/mermaid/`) — or just run `./setup.sh`, which does both
3. Install Spacemacs if not already installed
4. Launch Emacs - it will install packages on first run
5. Reload configuration with `SPC f e R`
6. Install the "Symbols Nerd Font Mono" font: `M-x nerd-icons-install-fonts`, then restart
7. Set up Git remote access (see below) so magit and the blame -> commit/PR
   commands (`SPC g s`, `SPC g o`, `SPC g O`) work

## Git Remote Setup (GitHub / Azure DevOps)

The config's blame helpers (`SPC g o` open commit, `SPC g O` open PR) are
**host-aware**: they detect the `origin` remote and build the correct web URL
for GitHub, Azure DevOps, GitLab, or Bitbucket. For those commands and magit
push/pull to work you need Git authentication set up for the host you use.

> **Which host does this laptop use?**
> - **Personal laptop → GitHub (`github.com`).** Follow the GitHub section.
> - **Work laptop → Azure DevOps (`dev.azure.com`).** Follow the Azure section.

### GitHub setup (personal laptop)

Personal projects live on `github.com`. Recommended: SSH keys.

1. **Generate an SSH key** (skip if `~/.ssh/id_ed25519.pub` already exists):
   ```bash
   ssh-keygen -t ed25519 -C "your_email@example.com"
   # press Enter for defaults; set a passphrase if you like
   ```

2. **Add the key to the macOS agent / keychain**:
   ```bash
   eval "$(ssh-agent -s)"
   ssh-add --apple-use-keychain ~/.ssh/id_ed25519
   ```
   Persist it by adding to `~/.ssh/config`:
   ```
   Host github.com
     AddKeysToAgent yes
     UseKeychain yes
     IdentityFile ~/.ssh/id_ed25519
   ```

3. **Add the public key to GitHub**:
   ```bash
   pbcopy < ~/.ssh/id_ed25519.pub   # copies the public key to clipboard
   ```
   Then paste it at GitHub → Settings → SSH and GPG keys → New SSH key.

4. **Test the connection**:
   ```bash
   ssh -T git@github.com
   # expect: "Hi <username>! You've successfully authenticated..."
   ```

5. **Clone with SSH so `origin` is an SSH URL** (the blame commands assume this):
   ```bash
   git clone git@github.com:<owner>/<repo>.git
   ```
   To flip an existing HTTPS clone to SSH:
   ```bash
   git remote set-url origin git@github.com:<owner>/<repo>.git
   ```

6. **(Optional) GitHub CLI for direct PR jumps** — `SPC g O` uses `gh` on
   GitHub to jump straight to the PR for a commit (otherwise it opens the
   commit page, which links the PR):
   ```bash
   brew install gh
   gh auth login          # choose GitHub.com, SSH, follow the browser prompt
   ```

7. **Set your Git identity** (once per laptop):
   ```bash
   git config --global user.name  "Your Name"
   git config --global user.email "your_email@example.com"
   ```

### Azure DevOps setup (work laptop)

Work projects live on `dev.azure.com` (org: e.g. `EducationLake`). Remotes look
like `git@ssh.dev.azure.com:v3/<org>/<project>/<repo>`.

1. **Generate an SSH key** (can reuse the one above, or make a work-specific key):
   ```bash
   ssh-keygen -t rsa -b 4096 -C "work_email@example.com" -f ~/.ssh/id_rsa_azure
   ```
   > Note: Azure DevOps has historically preferred RSA keys for SSH.

2. **Add the public key to Azure DevOps**:
   ```bash
   pbcopy < ~/.ssh/id_rsa_azure.pub
   ```
   Paste it at Azure DevOps → User settings (top-right avatar) → SSH public keys
   → New Key.

3. **Configure `~/.ssh/config`** so Azure uses the right key:
   ```
   Host ssh.dev.azure.com
     AddKeysToAgent yes
     UseKeychain yes
     IdentityFile ~/.ssh/id_rsa_azure
     HostkeyAlgorithms +ssh-rsa
     PubkeyAcceptedAlgorithms +ssh-rsa
   ```

4. **Test the connection**:
   ```bash
   ssh -T git@ssh.dev.azure.com
   # expect a "remote: Shell access is not supported" style success message
   ```

5. **Clone with the SSH v3 URL** (this is what the blame commands parse):
   ```bash
   git clone git@ssh.dev.azure.com:v3/<org>/<project>/<repo>
   ```

6. **No CLI needed for PR lookup**: on Azure, `SPC g O` opens
   `.../commit/HASH?_a=pullrequests` (the built-in "pull requests for this
   commit" view). `gh` does NOT work for Azure DevOps.

7. **Set your Git identity** for work repos (globally or per-repo):
   ```bash
   git config --global user.name  "Your Name"
   git config --global user.email "work_email@example.com"
   ```

### Verifying the blame -> commit/PR commands

After setup, open a file in a repo, put the cursor on a committed line, and:

- `SPC g B` — toggle inline blame (shows the commit hash)
- `SPC g o` — open that commit's web page in the browser
- `SPC g O` — open the PR (GitHub via `gh`, Azure via the commit's PR view)

If a command reports an error, check the `origin` remote is in the expected
form: `git config --get remote.origin.url`.

## Notes for AI Agents

- When asked to modify the Spacemacs config, edit ONLY `./.spacemacs` (the
  repo copy), then run `./deploy-spacemacs.sh` to update `~/.spacemacs`;
  never edit `~/.spacemacs` or `~/.spacemacs.local` by hand
- Always verify parentheses balance after editing (`check-parens` in
  `emacs-lisp-mode`, or read all top-level forms)
- Test configuration changes before committing
- Use descriptive commit messages for configuration changes
