#!/bin/bash
# Install tree-sitter grammars for Emacs

set -e

EMACS_TS_DIR="$HOME/.emacs.d/tree-sitter"
TEMP_DIR=$(mktemp -d)

echo "Creating tree-sitter directory..."
mkdir -p "$EMACS_TS_DIR"

echo "Installing tree-sitter grammars..."

# Function to install a grammar
install_grammar() {
    local name=$1
    local repo=$2

    echo "Installing $name..."
    cd "$TEMP_DIR"
    git clone --depth=1 "https://github.com/tree-sitter/$repo.git"
    cd "$repo"

    # Build the grammar
    if [ -f "src/scanner.c" ] || [ -f "src/scanner.cc" ]; then
        tree-sitter generate
    fi

    # Compile to dylib
    cc -shared -o "libtree-sitter-$name.dylib" \
        -I./src src/parser.c \
        $([ -f "src/scanner.c" ] && echo "src/scanner.c") \
        $([ -f "src/scanner.cc" ] && echo "src/scanner.cc -lstdc++") \
        -fPIC -O2

    # Install
    cp "libtree-sitter-$name.dylib" "$EMACS_TS_DIR/"
    echo "✓ Installed $name"
}

# Install CSS grammar
install_grammar "css" "tree-sitter-css"

# Optionally install other common grammars
read -p "Install JavaScript grammar? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    install_grammar "javascript" "tree-sitter-javascript"
fi

read -p "Install TypeScript grammar? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    install_grammar "typescript" "tree-sitter-typescript"
fi

read -p "Install Python grammar? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    install_grammar "python" "tree-sitter-python"
fi

# Cleanup
rm -rf "$TEMP_DIR"

echo ""
echo "✓ Installation complete!"
echo "Installed grammars in: $EMACS_TS_DIR"
ls -lh "$EMACS_TS_DIR"
