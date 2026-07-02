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

### Other Configurations

- **Whitespace cleanup**: `dotspacemacs-whitespace-cleanup 'trailing` (global)
- **Font**: JetBrainsMono Nerd Font, size 14
- **Mode line**: doom theme
- **Python**: LSP with pyright, ruff formatter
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
