# Spacemacs Development Environment Setup

This repository contains the configuration and setup scripts to replicate a complete Spacemacs development environment with LSP support for multiple languages.

## 🚀 Quick Setup

### Prerequisites
- [uv](https://github.com/astral-sh/uv) (Python package manager)
- [Spacemacs](https://github.com/syl20bnr/spacemacs) (Emacs distribution)

### Installation

1. **Install uv** (if not already installed):
   ```bash
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```

2. **Run the setup script**:
   ```bash
   ./setup-dev-env.sh
   ```

3. **Install Spacemacs** (if not already installed):
   ```bash
   git clone https://github.com/syl20bnr/spacemacs ~/.emacs.d
   ```

4. **Copy the Spacemacs configuration**:
   ```bash
   cp ~/.spacemacs ~/.spacemacs.backup  # Backup existing config
   # Copy the provided .spacemacs configuration
   ```

## 📋 Included Tools

### LSP Servers
- **pylsp** (Python LSP Server) - Python language support
- **ruff** - Python linting and formatting
- **semgrep** - Static analysis and security scanning
- **typescript-language-server** - TypeScript/JavaScript support
- **vscode-html-language-server** - HTML support
- **vscode-css-language-server** - CSS support
- **vscode-json-language-server** - JSON support

### Development Tools
- **isort** - Python import sorting
- **black** - Python code formatting
- **mypy** - Python type checking
- **pytest** - Python testing framework
- **jupyter** - Jupyter notebook support
- **ipython** - Enhanced Python REPL

## 🔧 Spacemacs Layers

The configuration includes the following Spacemacs layers:

### Core Layers
- `python` - Python development support
- `lsp` - Language Server Protocol support
- `auto-completion` - Code completion
- `syntax-checking` - Real-time syntax checking
- `git` - Git integration
- `helm` - Fuzzy finding and completion

### Language Support
- `html` - HTML support
- `typescript` - TypeScript support
- `javascript` - JavaScript support
- `yaml` - YAML support
- `toml` - TOML support
- `sql` - SQL support
- `markdown` - Markdown support

### Additional Features
- `ipython-notebook` - Jupyter notebook integration
- `treemacs` - File tree explorer
- `multiple-cursors` - Multiple cursor editing
- `org` - Org mode support
- `spell-checking` - Spell checking
- `version-control` - Version control integration

## ⚙️ Configuration Details

### LSP Configuration
- **Python**: Uses `pylsp` as the default Python LSP server
- **TypeScript/JavaScript**: Uses `typescript-language-server`
- **Web**: Uses VS Code language servers for HTML, CSS, and JSON
- **Semgrep**: Disabled by default (can be enabled by setting `lsp-semgrep-enabled t`)

### Key Bindings
- `SPC f e R` - Reload Spacemacs configuration
- `SPC m g g` - Magit status
- `SPC m c c` - Company completion
- `SPC m l` - LSP commands

## 🐛 Troubleshooting

### Common Issues

1. **LSP servers not starting**:
   - Ensure all tools are installed: `uv tool list`
   - Check LSP log: `SPC m l l` in Spacemacs

2. **Python LSP not working**:
   - Verify pylsp is installed: `pylsp --version`
   - Check Python path in LSP configuration

3. **Semgrep warnings**:
   - The configuration includes a fix for `semgrep/rulesRefreshed` notifications
   - If you see warnings, restart Emacs or reload configuration

### Updating Tools

```bash
# Update all tools
uv tool update --all

# Update specific tool
uv tool update ruff

# Check for outdated tools
uv tool list --outdated
```

## 📁 File Structure

```
.
├── .spacemacs                 # Spacemacs configuration
├── uv.toml                   # UV tool configuration
├── pyproject.toml            # Python project configuration
├── setup-dev-env.sh          # Setup script
└── SPACEMACS-SETUP.md        # This file
```

## 🔄 Sharing Configuration

To share this configuration with another machine:

1. Copy the entire repository
2. Run `./setup-dev-env.sh`
3. Copy the `.spacemacs` file to `~/.spacemacs`
4. Start Emacs and let Spacemacs install the layers

## 📚 Additional Resources

- [Spacemacs Documentation](https://develop.spacemacs.org/)
- [LSP Mode Documentation](https://emacs-lsp.github.io/lsp-mode/)
- [UV Documentation](https://docs.astral.sh/uv/)
- [Python LSP Server](https://github.com/python-lsp/python-lsp-server)

## 🤝 Contributing

If you find issues or want to add more tools:

1. Update `uv.toml` with new tools
2. Update `setup-dev-env.sh` if needed
3. Update this README
4. Test the setup on a clean machine