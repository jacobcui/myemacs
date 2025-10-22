#!/bin/bash
# Setup script for Spacemacs development environment
# This script installs all necessary tools and dependencies

set -e

echo "🚀 Setting up Spacemacs development environment..."

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo "❌ uv is not installed. Please install uv first:"
    echo "   curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

echo "✅ uv is installed"

# Install global tools for LSP servers
echo "📦 Installing LSP servers and development tools..."

# Core LSP servers
uv tool install python-lsp-server  # For pylsp
uv tool install ruff               # For Python linting/formatting
uv tool install semgrep            # For static analysis

# Language servers for web development
uv tool install typescript-language-server  # For TypeScript/JavaScript
uv tool install vscode-html-language-server # For HTML
uv tool install vscode-css-language-server  # For CSS
uv tool install vscode-json-language-server # For JSON

echo "✅ LSP servers installed"

# Install project dependencies
echo "📦 Installing project dependencies..."
uv sync --dev

echo "✅ Project dependencies installed"

# Verify installations
echo "🔍 Verifying installations..."

echo "Python LSP Server:"
pylsp --version

echo "Ruff:"
ruff --version

echo "Semgrep:"
semgrep --version

echo "TypeScript Language Server:"
typescript-language-server --version

echo "HTML Language Server:"
vscode-html-language-server --version

echo "CSS Language Server:"
vscode-css-language-server --version

echo "JSON Language Server:"
vscode-json-language-server --version

echo ""
echo "🎉 Development environment setup complete!"
echo ""
echo "Next steps:"
echo "1. Install Spacemacs if not already installed"
echo "2. Copy your ~/.spacemacs configuration"
echo "3. Start Emacs and let Spacemacs install the layers"
echo "4. The LSP servers should work automatically with your configuration"
echo ""
echo "Available tools:"
echo "- pylsp (Python LSP server)"
echo "- ruff (Python linting/formatting)"
echo "- semgrep (Static analysis)"
echo "- typescript-language-server (TypeScript/JavaScript)"
echo "- vscode-html-language-server (HTML)"
echo "- vscode-css-language-server (CSS)"
echo "- vscode-json-language-server (JSON)"