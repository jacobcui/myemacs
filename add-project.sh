#!/bin/bash

# Add current directory as a Projectile project
echo "Adding current directory as a Projectile project..."

# Get current directory
CURRENT_DIR=$(pwd)
echo "Current directory: $CURRENT_DIR"

# Check if it's a git repository
if [ -d ".git" ]; then
    echo "✓ Git repository detected"
else
    echo "⚠ Not a git repository, but will still add as project"
fi

# Add to Projectile using emacsclient if available
if command -v emacsclient >/dev/null 2>&1; then
    echo "Adding to Projectile via emacsclient..."
    emacsclient --eval "(progn (require 'projectile) (projectile-add-known-project \"$CURRENT_DIR\") (projectile-save-known-projects))" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✓ Successfully added to Projectile"
    else
        echo "⚠ Could not add via emacsclient (Emacs may not be running)"
        echo "You can add it manually in Emacs with:"
        echo "M-x projectile-add-known-project"
    fi
else
    echo "⚠ emacsclient not found"
    echo "You can add it manually in Emacs with:"
    echo "M-x projectile-add-known-project"
fi

echo ""
echo "To verify the project is recognized:"
echo "1. Open Emacs in this directory"
echo "2. Press SPC p p to switch projects"
echo "3. Or check with M-x projectile-project-name"