# My Emacs Configuration

## Project Overview

This repository contains my Spacemacs configuration for syncing across multiple laptops.

## Configuration Structure

### Dual Configuration Files

- **Primary config**: `~/.spacemacs` - The actual Spacemacs configuration file used by Emacs
- **Synced copy**: `./.spacemacs` - A copy in this repository for version control and syncing

**Important**: When modifying the configuration, ALWAYS update BOTH files to keep them in sync:
1. `/Users/Jacob.Cui1/.spacemacs` (home directory)
2. `/Users/Jacob.Cui1/projects/myemacs/.spacemacs` (repository)

After making changes, commit and push to allow syncing to other laptops.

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

### Other Configurations

- **Whitespace cleanup**: `dotspacemacs-whitespace-cleanup 'trailing` (global)
- **Font**: JetBrainsMono Nerd Font, size 14. Modeline icons (doom-modeline) use `nerd-icons`, which requires the **"Symbols Nerd Font Mono"** font — install it with `M-x nerd-icons-install-fonts` on every new machine.
- **Mode line**: doom theme
- **Treemacs**: Opens automatically on startup
- **macOS**: Command key mapped to Control
- **vterm**: Requires cmake (installed via Homebrew)

## Editing Guidelines

When making changes to `.spacemacs`:

1. **Always read the file first** before editing (required by tooling)
2. **Update both copies** (home directory and repository)
3. **Check parentheses** carefully - Elisp is sensitive to unmatched parens
4. **Test the changes** by reloading config (`SPC f e R`) or restarting Emacs
5. **Commit and push** changes to sync across machines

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
├── .spacemacs          # Synced copy of Spacemacs config
├── setup.sh            # Emacs installation script
├── CLAUDE.md           # This file
└── README.md           # (if needed)
```

## Setup on New Machine

1. Clone this repository
2. Copy `.spacemacs` to `~/.spacemacs`
3. Install Spacemacs if not already installed
4. Launch Emacs - it will install packages on first run
5. Reload configuration with `SPC f e R`

## Notes for Claude

- When asked to modify the Spacemacs config, update BOTH files
- Always verify parentheses balance after editing
- Test configuration changes before committing
- Use descriptive commit messages for configuration changes
